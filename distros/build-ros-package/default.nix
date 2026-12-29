{ stdenv, lib, python3Packages, rosDistro, rosVersion }:
{ buildType ? "catkin"
  # Too difficult to fix all the problems with the tests in each package
, doCheck ? false
# nixpkgs requires that either dontWrapQtApps is set or wrapQtAppsHook is added
# to nativeBuildInputs if a package depends on Qt5. This is difficult to achieve
# with auto-generated packages, so we just always disable wrapping except for
# packages that are overridden in distro-overlay.nix. This means some Qt5
# applications are broken, but allows all libraries that depend on Qt5 to build
# correctly.
, dontWrapQtApps ? true
, nativeBuildInputs ? [ ]
, buildInputs ? [ ]
, propagatedBuildInputs ? [ ]
, pythonPath ? [ ]
, CXXFLAGS ? ""
, NIX_LDFLAGS_BEFORE ? ""
, postFixup ? ""
, passthru ? { }
, separateDebugInfo ? true
, ...
}@args:

# Superflore records ROS <exec_depend>s in passthru.rosExecDepends, without
# propagating them. Some of them are needed at build time anyway: build tools
# such as the rosidl generators run during the build, and the CMake configs of
# dependencies may call find_package() on their <exec_depend>s. We can't tell
# which ones are needed, so, like colcon, we make the recursive runtime
# dependencies of all direct dependencies available.
let
  # Returns the ROS packages that drvs need at runtime, directly or indirectly.
  # The drvs themselves are included only if another one needs them.
  #
  # splice is "buildHost" for packages that run during the build and
  # "hostTarget" for those we build against. The two differ only when
  # cross-compiling. It's applied just to drvs, because their dependencies are
  # already for the right platform.
  rosRuntimeClosure = splice: drvs:
    let
      isRos = drv: drv != null && (drv.rosPackage or false);
      # propagatedBuildInputs contain, among others, <build_export_depend>s.
      runDepends = drv: (drv.rosExecDepends or [ ]) ++ (drv.propagatedBuildInputs or [ ]);
      # genericClosure visits each key only once. The key is the name, because
      # evaluating outPath would recurse infinitely if <exec_depend>s form a
      # cycle.
      toItems = drvs: map (drv: { key = drv.name; inherit drv; }) (lib.filter isRos drvs);
      roots = lib.filter isRos (map (drv: drv.__spliced.${splice} or drv) drvs);
      closure = builtins.genericClosure {
        startSet = toItems (lib.concatMap runDepends roots);
        operator = { drv, ... }: toItems (runDepends drv);
      };
      closureDrvs = map (item: item.drv) closure;
      # Such a cycle can also lead back to the package being built.
      isSelf = drv: (drv.pname or null) == (args.pname or null);
    in lib.filter (drv: !(isSelf drv)) closureDrvs;
in
(if buildType == "ament_python" then python3Packages.buildPythonPackage
else stdenv.mkDerivation) (args // {
  inherit doCheck dontWrapQtApps separateDebugInfo;
  # Superflore lists ROS build tools not only in nativeBuildInputs, but also in
  # buildInputs or propagatedBuildInputs. The closure for buildInputs therefore
  # covers them without starting from nativeBuildInputs.
  nativeBuildInputs = nativeBuildInputs ++ rosRuntimeClosure "buildHost" nativeBuildInputs;
  buildInputs = buildInputs ++ rosRuntimeClosure "hostTarget" (buildInputs ++ propagatedBuildInputs);

  # Disable warnings that cause "Log limit exceeded" errors on Hydra in lots of
  # packages that use Eigen
  CXXFLAGS = CXXFLAGS + "-Wno-deprecated-declarations -Wno-deprecated-copy";

  # Debian/Ubuntu use --as-needed by default:
  # https://salsa.debian.org/toolchain-team/gcc/-/blob/master/debian/patches/gcc-as-needed.diff
  # Not using it causes various failures with ROS pluginlib and class_loader.
  NIX_LDFLAGS_BEFORE = NIX_LDFLAGS_BEFORE + lib.optionalString stdenv.hostPlatform.isLinux " --as-needed";

  passthru = passthru // {
    rosPackage = true;
    inherit rosDistro rosVersion;
  };
} // lib.optionalAttrs (buildType == "ament_python") {
  dontUseCmakeConfigure = true;

  # Modeled after colcon.
  # As of 0.12.1, colcon uses the legacy distutils install.py script, so we do
  # the same. Using modern techniques, such as "pip install" with setuptools,
  # causes issues due to differences in setup.cfg interpretation. In particular,
  # it ignores the "install-scripts" directive, which is commonly used in ROS
  # to install binaries to "$out/lib/<package name>".
  # https://github.com/colcon/colcon-core/blob/0.12.1/colcon_core/task/python/build.py#L84
  format = "other";

  nativeBuildInputs = nativeBuildInputs ++ rosRuntimeClosure "buildHost" nativeBuildInputs ++ [ python3Packages.setuptools ];

  buildPhase = ''
    runHook preBuild

    python setup.py build

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/${python3Packages.python.sitePackages}"
    export PYTHONPATH="$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
    python setup.py install --prefix="$out" --single-version-externally-managed --record /dev/null

    runHook postInstall
  '';

  # Programs are wrapped with paths to their Python dependencies. By default,
  # these are only the propagated ones, so add <exec_depend>s here.
  pythonPath =
    let execDepends = passthru.rosExecDepends or [ ];
    in pythonPath ++ execDepends ++ rosRuntimeClosure "hostTarget" execDepends;

  postFixup = ''
    ${postFixup}
    find "$out/lib" -mindepth 1 -maxdepth 1 -type d ! -name '${python3Packages.python.libPrefix}' -print0 | while read -d "" libpkgdir; do
      wrapPythonProgramsIn "$libpkgdir" "$out ''${pythonPath[*]}"
    done
  '';

  # Fix error: separateDebugInfo = true requires __structuredAttrs if {dis,}allowedRequisites or {dis,}allowedReferences is set
  __structuredAttrs = separateDebugInfo;
})
