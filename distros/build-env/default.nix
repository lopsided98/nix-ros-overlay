# Provides a specialized version of buildEnv, designed specifically for ROS
# packages. It is useful when using a large number of ROS packages that would
# otherwise cause ROS_PACKAGE_PATH or other environment variables to become too
# long.
#
# All ROS and Python packages in the 'paths' closure are added to the
# environment, while other packages are propagated. This makes it usable in
# nix-shell, while preventing ROS_PACKAGE_PATH and CMAKE_PREFIX_PATH from
# becoming too large due to a huge number of ROS packages.
#
# By default, all binaries in the environment are wrapped, setting the relevant
# ROS environment variables, allowing use outside of nix-shell.
# Wrapping prefixes the existing variables with the buildEnv output, which
# ensures reproducibility and prevents an incompatible user environment from
# breaking the Nix setup. However, for development environments used within
# mkShell, it is often desirable for packages in the local ROS workspace to
# take precedence over Nix-built packages. This can be achieved by setting
# underlay to true.
{
  lib,
  stdenv,
  buildPackages,
  buildEnv,
  makeWrapper,
  python3,
  ros-environment,
}:
lib.extendMkDerivation {
  constructDrv = buildEnv;
  excludeDrvArgNames = [
    "underlay"
    "wrapPrograms"
  ];
  extendDrvArgs =
    finalAttrs:
    {
      paths ? [ ],
      wrapPrograms ? true,
      underlay ? false,
      postBuild ? "",
      passthru ? { },
      ...
    }@args:
    with lib;
    let
      isEnvPackage = drv: (drv.rosPackage or false) || (hasAttr "pythonModule" drv);
      # genericClosure visits each key only once, so cycles are not a problem.
      # Python can occur both with and without pythonModule, but with the same
      # outPath. Keep both, because one goes to the environment and the other is
      # propagated.
      toItems =
        drvs:
        map (drv: {
          key = "${boolToString (isEnvPackage drv)} ${drv.outPath}";
          inherit drv;
        }) (filter (drv: drv != null) drvs);
      # Superflore records ROS <exec_depend>s in passthru.rosExecDepends, without
      # propagating them.
      runDepends = drv: (drv.propagatedBuildInputs or [ ]) ++ (drv.rosExecDepends or [ ]);
      closure = map (item: item.drv) (
        builtins.genericClosure {
          startSet = toItems paths;
          operator = { drv, ... }: optionals (isEnvPackage drv) (toItems (runDepends drv));
        }
      );
      partitionedClosure = partition isEnvPackage closure;
      envPackages = partitionedClosure.right;
      otherPackages = partitionedClosure.wrong;

      xfix = if finalAttrs.underlay then "suffix" else "prefix";

    in
    {
      name = "ros-env";
      # Only add ROS packages to environment. The rest are propagated like normal.
      # ROS packages propagate a huge number of dependencies, which are all
      # added to the environment with nix-shell -p, but would not normally not be
      # added with buildEnv. This file adds all specified ROS packages and their
      # ROS dependencies to the environment, while propagating other packages like
      # nix-shell -p does.
      paths = envPackages;

      derivationArgs = {
        # Read back via finalAttrs, so that overrideAttrs can change them.
        inherit underlay wrapPrograms;

        nativeBuildInputs = optional finalAttrs.wrapPrograms makeWrapper;
        propagatedBuildInputs = otherPackages;

        # Disable redundant fixup operations.
        # The fixupPhase is needed for shell hooks and input propagation, but other
        # things like RPATH shrinking and shebang patching are not needed, as the
        # original packages should have already been fixed up.
        dontPatchELF = true;
        noAuditTmpdir = true;
        dontGzipMan = true;
        dontPatchShebangs = true;
        dontMoveLib64 = true;

        # nixpkgs's buildEnv disables substitutes, which can lead to
        # unnecessarily long build times for development environments.
        allowSubstitutes = true;
      };

      postBuild =
        assert assertMsg (
          finalAttrs.underlay -> finalAttrs.wrapPrograms
        ) "Setting underlay without wrapPrograms has no effect.";
        postBuild
        + ''
          "${buildPackages.perl}/bin/perl" "${./setup-hook-builder.pl}"
        ''
        + optionalString finalAttrs.wrapPrograms ''
          if [ -d "$out/bin" ]; then
            find -L "$out/bin" -executable -type f -xtype l -print0 | \
            while IFS= read -r -d "" link; do
              file="$(readlink "$link")"
              rm "$link"
              # Remove unwrapped versions of binaries
              if [[ "$(basename "$link")" == .*-wrapped ]]; then continue; fi

              makeWrapper "$file" "$link" \
                --${xfix} PATH : "$out/bin" \
                --${xfix} LD_LIBRARY_PATH : "$out/lib" \
                --${xfix} PYTHONPATH : "$out/${python3.sitePackages}" \
                --${xfix} CMAKE_PREFIX_PATH : "$out" \
                --${xfix} AMENT_PREFIX_PATH : "$out" \
                --${xfix} ROS_PACKAGE_PATH : "$out/share" \
                --${xfix} GZ_CONFIG_PATH : "$out/share/gz" \
                --set ROS_DISTRO '${ros-environment.rosDistro}' \
                --set ROS_VERSION '${toString ros-environment.rosVersion}' \
                --set ROS_PYTHON_VERSION '${lib.versions.major python3.version}' \
                ''${rosWrapperArgs[@]}
            done
          fi
        '';

      passthru = passthru // {
        env = stdenv.mkDerivation {
          name = "interactive-ros-env";

          buildInputs = [ finalAttrs.finalPackage ];

          buildCommand = ''
            echo >&2 ""
            echo >&2 "*** ROS 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
            echo >&2 ""
            exit 1
          '';
        };
      };
    };
  transformDrv =
    drv:
    drv.overrideAttrs (
      { buildCommand, ... }: {
        # Hack to execute buildPhase and fixupPhase instead of just
        # buildCommand provided by nixpkgs buildEnv. We need fixupPhase
        # for shell hooks to set ROS env. variables and for input
        # propagation.
        buildCommand = null;
        oldBuildCommand = buildCommand;
        buildPhase = ''
          . $NIX_ATTRS_SH_FILE
          runHook preBuild
          eval "$oldBuildCommand"
          # postBuild is run in oldBuildCommand
        '';
        phases = [
          "buildPhase"
          "fixupPhase"
        ];
      }
    );
}
