# Builds one ROS distro package set as a scope. It is used for the
# official ROS distros in this overlay, but external code can also use
# it to create custom ROS distros: call rosPackages.lib.mkRosDistro
# with custom derivations. The resulting set includes this repo's
# build functions (e.g. buildRosPackage) and fixups.
{
  # The distro's name, e.g. "jazzy". It must be the distro's attribute name
  # in rosPackages (rosPackages.jazzy), because cross-compilation finds the
  # build platform's copy of the distro by this name. Without `base`, it is
  # also the value of the ROS_DISTRO environment variable; with `base`,
  # ROS_DISTRO comes from base.
  distro,
  # Another distro scope to layer on, for example rosPackages.jazzy. The result
  # holds base's packages overlaid with `packages`, and keeps base's ROS_DISTRO
  # and fixups, so a layered distro can itself be a base. When null, the
  # distro is built from `packages` alone, and ROS_DISTRO and the fixups
  # follow `distro`.
  #
  # Why not base.overrideScope? The overridden scope still finds its
  # build platform's copy under base's name, which lacks the added
  # packages. Under a new name, cross-compiling then silently falls
  # back to the host platform's package for their build-time uses,
  # building them for the wrong platform. With `base`, the copy is
  # correctly found under `distro`. Also, overrideScope applies after
  # base's fixups, so a package it replaces loses them; with `base`,
  # the fixups apply to the replacement too.
  base ? null,
  # The distro's packages. Either one of the following, or a list of them
  # applied in order:
  #  - an overlay function (rosSelf: rosSuper: { ... }),
  #  - a file containing such an overlay, e.g. a superflore generated.nix,
  #  - a directory containing generated.nix,
  #  - a directory with one <pkg>/default.nix per package.
  packages ? if base == null then ./. + "/${distro}/generated.nix" else [ ],
  # The name of a distro bundled in this repo (e.g. "jazzy") whose fixups are
  # applied on top of the packages. The fixups are the common overrides,
  # ros2-overlay.nix, the Qt 5 or Qt 6 overlay (depending on that distro) and
  # <overridesFrom>/overrides.nix. Set it when your distro has a different
  # name but its packages come from a bundled one, e.g. a snapshot of jazzy;
  # set it to null to apply no fixups. Fixups for packages your set doesn't
  # have are skipped.
  overridesFrom ? if base == null then distro else base.rosDistroArgs.overridesFrom,
}:
self: super:
let
  qtVersion = if builtins.elem overridesFrom [ "humble" "jazzy" ] then "5" else "6";

  pythonOverridesFor = with self.lib; prevPython: prevPython // {
    pkgs = prevPython.pkgs.overrideScope (pyFinal: pyPrev: {
      wxPython = pyFinal.wxPython_4_2;

      # ROS is not compatible with empy 4
      empy = pyFinal.empy_3;
    });
  };

  # What a distro layered on this one starts from.
  rosDistroArgs = {
    inherit overridesFrom;
    rosDistro = if base == null then distro else base.rosDistroArgs.rosDistro;
    packages = (if base == null then [ ] else base.rosDistroArgs.packages)
      ++ self.lib.toList packages;
  };

  core = rosSelf: rosSuper: {
    recurseForDerivations = true;
    inherit rosDistroArgs;
    lib = super.lib // import ../lib { inherit self rosSelf; };

    callPackage = self.newScope rosSelf;

    buildRosPackage = rosSelf.callPackage ./build-ros-package {
      # ROS_VERSION. Only ROS 2 distros are maintained here now.
      rosVersion = 2;
      inherit (rosDistroArgs) rosDistro;
    };

    buildEnv = rosSelf.callPackage ./build-env {
      inherit (self) buildEnv;
    };

    python3 = pythonOverridesFor rosSelf.rosPython or self.python3;
    python3Packages = rosSelf.python3.pkgs;

    boost = self.boost.override {
      python = rosSelf.python3;
      enablePython = true;
    };
  };

  mrptOverrides = rosSelf: rosSuper:
    let
      patchMrptExternalProjectGit = pkg:
        let
          inherit (rosSuper.lib) head splitString patchExternalProjectGit;
          # CMakeLists.txt sets MRPT_VERSION_TO_DOWNLOAD to the
          # version from package.xml. Let's use version from Nix, which should be the same.
          rev = head (splitString "-" pkg.version); # Ignore ROS release such as "-r1".
        in
        (patchExternalProjectGit pkg {
          url = "https://github.com/MRPT/mrpt.git";
          originalRev = "\${MRPT_VERSION_TO_DOWNLOAD}";
          inherit rev;
          fetchgitArgs.hash = {
            "2.15.21" = "sha256-lx40Oma7HR2vgf2ZSZUMaPW60jIOUcf9i+RHbvzzp3Y=";
          }.${rev};
        }).overrideAttrs ({ postPatch ? "", buildInputs ? [], ... }: {
          postPatch = postPatch + ''
            src=$(awk '/^URL/ { print gensub(/"/, "", "g", $2) }' CMakeLists.txt)
            read -r version < $src/version_prefix.txt
            if [[ $version != "${rev}" ]]; then
              echo "MRPT version mismatch: $version != "${rev}". Is fetchgitArgs.hash in patchMrptExternalProjectGit up to date?"
              exit 1
            fi
          '';
          buildInputs = buildInputs ++ [
            # Work around problems reported in
            # https://github.com/MRPT/mrpt/pull/1338 and
            # https://github.com/MRPT/mrpt_ros/pull/5
            rosSelf.octomap or self.octomap
            # If libfyaml is not found, cmake tries to download it, which fails
            self.libfyaml
          ];
        });
    in rosSuper.lib.genAttrs [
      "mrpt-apps"
      "mrpt-libapps"
      "mrpt-libbase"
      "mrpt-libgui"
      "mrpt-libhwdrivers"
      "mrpt-libmaps"
      "mrpt-libmath"
      "mrpt-libnav"
      "mrpt-libobs"
      "mrpt-libopengl"
      "mrpt-libposes"
      "mrpt-libslam"
      "mrpt-libtclap"
    ] (name: patchMrptExternalProjectGit rosSuper.${name});

  commonOverrides = rosSelf: rosSuper: with rosSelf.lib; {
    # ROS package overrides/fixups

    # Some third-party packages are available in rodistro,
    # but have a better packaging in nixpkgs, so use it instead
    inherit (self) jrl-cmakemodules eiquadprog;
    inherit (self.python3Packages)
      coal
      crocoddyl
      eigenpy
      nanoeigenpy
      ndcurves
      # osrf_pycommon is being replaced by a system package in Lyrical
      # and later (see https://github.com/ros2/launch/pull/817). Don't
      # use the rosdistro package anywhere to to prevent conflicts in
      # buildEnv like this:
      # > pkgs.buildEnv error: two given paths contain a conflicting subpath:
      # > `/nix/store/ja30k3h9akgjwh7cgaq764cdz6390lln-python3.14-osrf_pycommon-2.1.7/lib/python3.14/site-packages/osrf_pycommon/__pycache__/__init__.cpython-314.pyc' and
      # > `/nix/store/wa62xv62l995ks1nscidwmliavhw1rlb-python3.14-ros-lyrical-osrf-pycommon-2.1.7-r3/lib/python3.14/site-packages/osrf_pycommon/__pycache__/__init__.cpython-314.pyc'
      osrf-pycommon
      pinocchio
      proxsuite
      tsid
      ;

    # also available in nixpkgs, but under a different name
    # ref. https://github.com/ros/rosdistro/pull/53263
    example-robot-descriptions = self.python3Packages.example-robot-data;

    foonathan-memory-vendor = rosSuper.foonathan-memory-vendor.overrideAttrs ({
      propagatedBuildInputs ? [], ...
    }: {
      # Use system package instead of fetching source from github
      propagatedBuildInputs = propagatedBuildInputs ++ [ self.foonathan-memory ];
    });

    freeimage = null; # Get rid of freeimage

    gazebo-ros = rosSuper.gazebo-ros.overrideAttrs ({ ... }:{
      setupHook = ./gazebo-ros-setup-hook.sh;
    });

    gtsam = rosSuper.gtsam.overrideAttrs ({
      cmakeFlags ? [], ...
    }: {
      cmakeFlags = cmakeFlags ++ [
        # Don't use vendored version of Eigen, which can collide with
        # Eigen version in dependent packages.
        "-DGTSAM_USE_SYSTEM_EIGEN=ON"
        # Don't depend on Boost. This is in line with
        # https://github.com/borglab/gtsam/pull/2543, which disabled
        # Boost dependency in ROS builds.
        "-DGTSAM_ENABLE_BOOST_SERIALIZATION=OFF"
        "-DGTSAM_USE_BOOST_FEATURES=OFF"
      ];
    });

    # hpp-fcl was renamed to coal and we use the version from nixpkgs (see above)
    hpp-fcl = rosSelf.coal;

    joint-state-publisher-gui = rosSuper.joint-state-publisher-gui.overrideAttrs ({
      nativeBuildInputs ? [], postFixup ? "", ...
    }: {
      dontWrapQtApps = false;
      postFixup = postFixup + ''
        wrapQtApp "$out/lib/joint_state_publisher_gui/joint_state_publisher_gui"
      '';
    });

    librealsense2 = rosSuper.librealsense2.overrideAttrs ({
      buildInputs ? [], ...
    }: {
      buildInputs = buildInputs ++ [ self.glfw self.libGLU ];
    });

    mavlink = rosSuper.mavlink.overrideAttrs ({
      postPatch ? "", buildInputs ? [], ...
    }: {
      postPatch = postPatch + ''
        substituteInPlace CMakeLists.txt --replace-fail /usr/bin/env '${self.buildPackages.coreutils}/bin/env'
        patchShebangs pymavlink/tools/mavgen.py
      '';
      ROS_PYTHON_VERSION = 3;
      # Fix eval failure. The future module is broken with Python
      # 3.13+, but mavlink does not need it despite declaring it as
      # dependency.
      # See https://github.com/lopsided98/nix-ros-overlay/pull/877#issuecomment-4729142031
      buildInputs = builtins.filter (p: p.pname != "future") buildInputs;
    });

    mrt-cmake-modules = rosSuper.mrt-cmake-modules.overrideAttrs ({
      postPatch ? "", ...
    }: {
      postPatch = postPatch + ''
        substituteInPlace CMakeLists.txt \
          --replace-fail 'cmake_minimum_required(VERSION 3.0.2)' 'cmake_minimum_required(VERSION 3.5)'
      '';
    });

    mujoco-ros2-control = rosSuper.mujoco-ros2-control.overrideAttrs ({
      cmakeFlags ? [], postPatch ? "", ...
    }: {
      # Fail the build rather than plugin loading if symbols from mujoco's
      # static libsimulate.a are not found.
      cmakeFlags = cmakeFlags ++ [ "-DCMAKE_SHARED_LINKER_FLAGS=-Wl,--no-undefined" ];
      # nixpkgs' mujoco doesn't export a lodepng target nor install its header,
      # but libsimulate.a contains the compiled lodepng. Provide just the
      # header, from the same lodepng revision as used by mujoco.
      postPatch = postPatch + ''
        substituteInPlace CMakeLists.txt --replace-fail \
          'find_package(lodepng REQUIRED)' \
          'add_library(lodepng INTERFACE)
          target_include_directories(lodepng INTERFACE "${self.mujoco.pin.lodepng}")'

        # nixpkgs' mujoco is built with LTO, but stripping libsimulate.a
        # regenerates its index without the LTO symbols, so the linker doesn't
        # find them. Link with a copy having the correct index.
        # TODO: Remove after https://github.com/NixOS/nixpkgs/pull/608006 is available here
        cp --no-preserve=mode ${self.mujoco}/lib/libsimulate.a .
        ${self.stdenv.cc.cc}/bin/gcc-ranlib libsimulate.a
        substituteInPlace CMakeLists.txt --replace-fail \
          'find_package(mujoco_vendor REQUIRED)' \
          'find_package(mujoco_vendor REQUIRED)
          set_target_properties(mujoco::libmujoco_simulate PROPERTIES
            IMPORTED_LOCATION_RELEASE "''${CMAKE_CURRENT_SOURCE_DIR}/libsimulate.a")'
      '';
    });

    mujoco-vendor = rosSuper.mujoco-vendor.overrideAttrs ({
      cmakeFlags ? [], propagatedBuildInputs ? [], patches ? [], ...
    }: {
      cmakeFlags = cmakeFlags ++ [ "-DAMENT_VENDOR_POLICY=NEVER_VENDOR" ];
      propagatedBuildInputs = propagatedBuildInputs ++ [ self.mujoco ];
    });

    onnxruntime-vendor = rosSuper.onnxruntime-vendor.overrideAttrs ({
      cmakeFlags ? [], propagatedBuildInputs ? [], ...
    }: {
      cmakeFlags = cmakeFlags ++ [ "-DAMENT_VENDOR_POLICY=NEVER_VENDOR" ];
      propagatedBuildInputs = propagatedBuildInputs ++ [ self.onnxruntime ];
    });

    plotjuggler = rosSuper.plotjuggler.overrideAttrs ({
      nativeBuildInputs ? [], ...
    }: {
      dontWrapQtApps = false;
      nativeBuildInputs = nativeBuildInputs ++ [ self.qt5.wrapQtAppsHook ];
      postFixup = ''
        wrapQtApp "$out/lib/plotjuggler/plotjuggler"
      '';
    });

    qt5or6 = if qtVersion == "5" then self.qt5 else self.qt6;

    rtabmap-viz = rosSuper.rtabmap-viz.overrideAttrs ({
      postFixup ? "", ...
    }: {
      dontWrapQtApps = false;
      postFixup = postFixup + ''
        wrapQtApp "$out/lib/rtabmap_viz/rtabmap_viz"
      '';
    });

    swri-console = rosSuper.swri-console.overrideAttrs ({
      nativeBuildInputs ? [], ...
    }: {
      dontWrapQtApps = false;
      nativeBuildInputs = nativeBuildInputs ++ [ rosSelf.qt5or6.wrapQtAppsHook ];
      postFixup = ''
        wrapQtApp "$out/lib/swri_console/swri_console";
      '';
    });

    # We map ROS packages that depend on Ubuntu's libexpected-dev to
    # depend on tl-expected-nixpkgs. We cannot use the name
    # tl-expected because it is shadowed by tl-expected package from
    # rosdistro.
    tl-expected-nixpkgs = self.tl-expected;

    ublox-dgnss-node = rosSuper.ublox-dgnss-node.overrideAttrs ({
      postPatch ? "", ...
    }: {
      # https://github.com/aussierobots/ublox_dgnss/pull/59
      postPatch = postPatch + ''
        substituteInPlace include/ublox_dgnss_node/ubx/utils.hpp \
          --replace-fail "#include <vector>" "#include <vector>"$'\n'"#include <algorithm>"
      '';
    });

    # vcstool was replaced by vcs2l in nixpkgs (https://github.com/NixOS/nixpkgs/pull/499630)
    # TODO: Make this change in rosdep after master is moved to nixpkgs without vcstool.
    vcstool = self.vcs2l;

  } // (mrptOverrides rosSelf rosSuper);

  otherSplices = {
    selfBuildBuild = self.pkgsBuildBuild.rosPackages.${distro};
    selfBuildHost = self.pkgsBuildHost.rosPackages.${distro};
    selfBuildTarget = self.pkgsBuildTarget.rosPackages.${distro};
    selfHostHost = self.pkgsHostHost.rosPackages.${distro};
    selfTargetTarget = self.pkgsTargetTarget.rosPackages.${distro} or {};
  };

  keep = rosSelf: {
    inherit (rosSelf) lib buildRosPackage rosDistroArgs;
  };

  # Turns one entry of `packages` into a rosSelf: rosSuper: overlay:
  #  - an overlay function is returned unchanged,
  #  - a directory containing generated.nix imports that file,
  #  - any other directory becomes overlay with one package per
  #    <pkg>/default.nix in it (the layout ros2nix and `superflore
  #    --only` produce),
  #  - any other file is imported as an overlay.
  packageSetOverlay = p:
    if builtins.isFunction p then p
    else if builtins.pathExists (p + "/generated.nix") then import (p + "/generated.nix")
    else if builtins.readFileType p == "directory" then
      (rosSelf: _: self.lib.mapAttrs (n: _: rosSelf.callPackage (p + "/${n}") { })
        (self.lib.filterAttrs (n: t: t == "directory" && builtins.pathExists (p + "/${n}/default.nix"))
          (builtins.readDir p)))
    else import p;

  packageOverlays = map packageSetOverlay rosDistroArgs.packages;

  # Whether the set includes the bundled packages the fixups were written for.
  usesBundledSet = builtins.elem (./. + "/${overridesFrom}/generated.nix") rosDistroArgs.packages;

  # The bundled overrides name every package in the bundled distros. Against a
  # set from elsewhere, keep only those that override a package that
  # exists or that add something no bundled distro defines (aliases, packages
  # taken from nixpkgs). Names come from every bundled distro, so a set
  # generated from a rosdistro of its own, under a name this repo doesn't
  # know, is pruned as well as one derived from a bundled distro.
  bundledNames = self.lib.foldl' (acc: d: acc // import (./. + "/${d}/generated.nix") { } { }) { }
    (builtins.filter (d: builtins.pathExists (./. + "/${d}/generated.nix"))
      (builtins.attrNames (builtins.readDir ./.)));
  pruneMissing = overlay:
    if usesBundledSet then overlay
    else rosSelf: rosSuper: self.lib.filterAttrs
      (n: _: rosSuper ? ${n} || !(bundledNames ? ${n}))
      (overlay rosSelf rosSuper);

  bundledOverrides = map pruneMissing ([ commonOverrides ]
    ++ [ (import ./ros2-overlay.nix self) ]
    ++ self.lib.optional (qtVersion == "5") (import ./qt5-overlay.nix self)
    ++ self.lib.optional (qtVersion == "6") (import ./qt6-overlay.nix self)
    ++ self.lib.optional (builtins.pathExists (./. + "/${overridesFrom}/overrides.nix"))
      (import (./. + "/${overridesFrom}/overrides.nix") self));
in self.lib.makeScopeWithSplicing
  self.splicePackages
  self.newScope
  otherSplices
  keep
  (_: {})
  (rosSelf: self.lib.composeManyExtensions ([ core ]
    ++ packageOverlays
    ++ self.lib.optionals (overridesFrom != null) bundledOverrides
  ) rosSelf {})
