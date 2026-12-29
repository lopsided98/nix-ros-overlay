self:
rosSelf: rosSuper:
let
  rtabmapPostPatchAarch64 = {
    postPatch ? "", ...
  }: {
    # Fix https://github.com/lopsided98/nix-ros-overlay/issues/815 by
    # disabling the aarch64-specific code that searches in /opt.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail 'if(CMAKE_SYSTEM_PROCESSOR STREQUAL "aarch64")' 'if(FALSE)'
    '';
  };
in
with rosSelf.lib; {

  ament-cmake-core = rosSuper.ament-cmake-core.overrideAttrs ({
    propagatedBuildInputs ? [],
    nativeBuildInputs ? [], ...
  }: let
    setupHook = rosSelf.callPackage ./ament-cmake-core-setup-hook { };
  in {
    propagatedBuildInputs = [ setupHook ] ++ propagatedBuildInputs;
    nativeBuildInputs = [ setupHook ] ++ nativeBuildInputs;
    outputs = [ "out" "dev" ];
  });

  ament-cmake-vendor-package = rosSuper.ament-cmake-vendor-package.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Install to standard directories instead of /opt. With Nix, we don't have
    # to worry about collisions with system packages and Nix tooling generally
    # expects standard directories.
    postPatch = postPatch + ''
      substituteInPlace cmake/ament_vendor.cmake \
        --replace-fail 'opt/''${PROJECT_NAME}' .
      substituteInPlace cmake/templates/vendor_package.dsv.in \
        --replace-fail 'opt/@PROJECT_NAME@/' ""
      substituteInPlace cmake/templates/{vendor_package.sh.in,vendor_package_cmake_prefix.cmake.in,vendor_package_cmake_prefix.sh.in} \
        --replace-fail '/opt/@PROJECT_NAME@' ""
      substituteInPlace cmake/templates/vendor_package_cmake_prefix.dsv.in \
        --replace-fail 'opt/@PROJECT_NAME@' ""
    '' +
    # Allow ament-cmake-vendor-package to work in Nix build sandbox
    # without network access.
    ''
      # Rename the macro so that we can wrap it with our wrapper
      substituteInPlace cmake/ament_vendor.cmake \
        --replace-fail 'macro(ament_vendor TARGET_NAME)' 'macro(ament_vendor_orig TARGET_NAME)'
      cp ${./ament_vendor_wrapper.cmake} ament_vendor_wrapper.cmake
      # Add our wrapper to the list of cmake files
      substituteInPlace CMakeLists.txt \
        --replace-fail 'CONFIG_EXTRAS' 'CONFIG_EXTRAS "ament_vendor_wrapper.cmake"'
    '';
  });

  ardrone-sdk = rosSuper.ardrone-sdk.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    # https://github.com/vtalpaert/ardrone-ros2/pull/2
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  # elfutils is Linux-only, and BackwardConfigAment.cmake already degrades to
  # libbfd or to no debug info when libdw is absent. Declaring it
  # unconditionally makes backward-ros, and everything depending on it, fail
  # to evaluate on Darwin.
  backward-ros = (rosSuper.backward-ros.override (optionalAttrs self.stdenv.hostPlatform.isDarwin {
    elfutils = null;
  })).overrideAttrs ({ postPatch ? "", ... }: {

    # The `--as-needed` flag directs the linker to search all libraries specified
    # during its invocation to identify which ones contain the symbols required by the binary.
    #
    # Due to the nixpkgs binutils wrapper and the reliance to `propagatedBuildInputs`,
    # the overlay often propagates an excessive number of libraries.
    #
    # As a result, the `--as-needed` flag can significantly increase the time the linker
    # spends searching through these libraries, potentially causing builds to fail to complete.

    postPatch = postPatch + ''
     sed '/-Wl,--as-needed/d' -i cmake/BackwardConfigAment.cmake
    '';
  });

  behaviortree-cpp = rosSuper.behaviortree-cpp.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    # Don't use vendored tinyxml-2. Other packages like
    # nav2-behavior-tree, can be linked against different tinyxml-2
    # version propagated via their dependencies from nixpkgs. This can
    # lead to inconsistencies causing segfaults:
    # https://github.com/lopsided98/nix-ros-overlay/issues/648
    # https://github.com/BehaviorTree/BehaviorTree.CPP/issues/1014
    cmakeFlags = cmakeFlags ++ [ "-DUSE_VENDORED_TINYXML2=OFF" ];
  });


  # Cartographer is unmaintained upstream:
  # https://github.com/cartographer-project/cartographer?tab=readme-ov-file#a-note-for-ros-users
  cartographer = rosSuper.cartographer.overrideAttrs ({
    nativeBuildInputs ? [],
    postPatch ? "", ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];

    # Add ABSL_ prefix to thread annotation macros. See
    # https://github.com/abseil/abseil-cpp/commit/6acb60c161f1203e6eca929b87f2041da7714bfe
    # Note that the mentioned ABSL_LEGACY_THREAD_ANNOTATIONS is no
    # longer available so we have to patch all call sites.
    postPatch = ''
      sed -i -Ee 's/\<(LOCKS_EXCLUDED|EXCLUSIVE_LOCKS_REQUIRED|GUARDED_BY)\>/ABSL_\1/g' \
          $(find -name \*.h -o -name \*.cc )

      # Fix false-positive "error: 'SR.16021' is used uninitialized"
      # in mapping/id.h with gcc16
      substituteInPlace cmake/functions.cmake --replace-fail \
        'google_add_flag(GOOG_CXX_FLAGS "-Werror=uninitialized")' ""
    '';
  });

  cartographer-ros = rosSuper.cartographer-ros.overrideAttrs ({
    patches ? [],
    postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Fix compilation with glog >= 0.7.0 (https://github.com/ros2/cartographer_ros/pull/76)
      (self.fetchpatch2 {
        url = "https://github.com/ros2/cartographer_ros/commit/58cd253615606efbf0bf69d16a932d35aadef1f7.patch?full_index=1";
        hash = "sha256-Qlo6V44AhbDYCSIxfDFr/puTNP3n2qICiM3HSZbr9zA=";
        stripLen = 1;
      })
    ];

    # Add ABSL_ prefix to thread annotation macros. See details above.
    postPatch = ''
      sed -i -Ee 's/\<(LOCKS_EXCLUDED|EXCLUSIVE_LOCKS_REQUIRED|GUARDED_BY)\>/ABSL_\1/g' \
          $(find -name \*.h -o -name \*.cpp )
    '';
  });

  cloudini-lib = (rosSuper.cloudini-lib.override {
    lz4 = self.lz4.overrideAttrs ({
      cmakeFlags ? [], ...
    }: {
      cmakeFlags = cmakeFlags ++ [
        "-DBUILD_STATIC_LIBS=ON"
        "-DBUILD_TESTING=ON"
      ];
    });
    zstd = self.zstd.override { enableStatic = true; };
  }).overrideAttrs { doCheck = true; };

  cyclonedds = rosSuper.cyclonedds.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    cmakeFlags = cmakeFlags ++ [
      # Tries to download something with maven
      "-DBUILD_IDLC=OFF"
      # src/tools/ddsperf/CMakeFiles/ddsperf_types_generate.dir/build.make:74: *** target pattern contains no '%'.  Stop.
      "-DBUILD_DDSPERF=OFF"
    ];
  });

  fastrtps = rosSuper.fastrtps.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    cmakeFlags = cmakeFlags ++ optionals (!self.stdenv.buildPlatform.canExecute self.stdenv.hostPlatform) (
      [ "-DSM_RUN_RESULT=0" ] ++
      optional (self.stdenv.isLinux || self.stdenv.hostPlatform.isDarwin)
        "-DSM_RUN_RESULT__TRYRUN_OUTPUT=PTHREAD_RWLOCK_PREFER_READER_NP"
    );
  });

  fmilibrary-vendor = patchExternalProjectGit rosSuper.fmilibrary-vendor {
    url = "https://github.com/modelon-community/fmi-library.git";
    rev = "2.2.3";
    revVariable = "fmilibrary_version";
    fetchgitArgs.hash = "sha256-i8EtjPMg39S/3RyoUaXm5A8Nu/NbgAwjxRCdyh2elyU=";
  };

  gmock-vendor = rosSuper.gmock-vendor.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    buildInputs = [];
    nativeBuildInputs = nativeBuildInputs ++ [ self.buildPackages.cmake ];
  });

  gtest-vendor = rosSuper.gtest-vendor.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    buildInputs = [];
    nativeBuildInputs = nativeBuildInputs ++ [ self.buildPackages.cmake ];
  });

  gz-tools-vendor = rosSuper.gz-tools-vendor.overrideAttrs {
    setupHook = self.writeText "gz-tools-setup-hook.sh" ''
      addGzConfigPath() {
        if [ -d "$1/share/gz" ]; then
            addToSearchPath GZ_CONFIG_PATH "$1/share/gz"
        fi
      }
      addEnvHooks "$targetOffset" addGzConfigPath
    '';
  };

  iceoryx-posh = rosSuper.iceoryx-posh.overrideAttrs ({
    patches ? [],
    buildInputs ? [],
    cmakeFlags ? [], ...
  }: {
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/eclipse-iceoryx/iceoryx/commit/d4519632964794553791ef3f951ed47ca52ebbb6.patch?full_index=1";
        hash = "sha256-4RPcmeZqdwc2uFW+j3DA5IqE2Jop6U/u4M7sdIeE+jg=";
        stripLen = 1;
      })
    ];

    buildInputs = buildInputs ++ [ self.cpptoml ];
    cmakeFlags = cmakeFlags ++ [ "-DDOWNLOAD_TOML_LIB=OFF" ];
  });

  libcamera = rosSuper.libcamera.overrideAttrs ({
    postPatch ? "",
    nativeBuildInputs ? [], ...
  }: {
    # Nixpkgs defaults to enabling all optional features, but we
    # enable only features for which ROS package.xml declares
    # dependencies.
    mesonAutoFeatures = "auto";
    postPatch = postPatch + ''
      patchShebangs --build \
        src/py/libcamera/*.py \
        utils
    '';
    nativeBuildInputs = nativeBuildInputs ++ [ self.ninja ];
  });

  # Fix for loading the default plugins for the `move-group` executable.
  #
  # Essentially the executable tries to dynamically load the capabilites .so to
  # allow users to hook into various functions, but this mechanism relies on
  # specific linker flags that are absent in the Nix build. The actual solution
  # is likely some upstream changes to moveit, but this is a practical solution
  # until somebody can dig into it.
  #
  # See for more details: https://github.com/lopsided98/nix-ros-overlay/issues/264
  moveit-ros-move-group = rosSuper.moveit-ros-move-group.overrideAttrs({
    postFixup ? "", ...
  }: {
    postFixup = postFixup + ''
      patchelf --add-needed libmoveit_move_group_default_capabilities.so $out/lib/moveit_ros_move_group/move_group
      patchelf --add-needed libmoveit_move_group_default_capabilities.so $out/lib/moveit_ros_move_group/list_move_group_capabilities
    '';
  });

  mujoco-3d-lidar = rosSuper.mujoco-3d-lidar.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # See https://github.com/google-deepmind/mujoco/commit/2810edd27ab70d86d297b91430a1d0903745abe3
    postPatch = postPatch + ''
      substituteInPlace include/mujoco_3d_lidar/3dlidar.h src/3dlidar.cpp \
        --replace-fail '#include <mujoco/mjtnum.h>' '#include <mujoco/mjtype.h>'
    '';
  });

  plotjuggler = (rosSuper.plotjuggler.override {
    lz4 = self.lz4.overrideAttrs ({
      cmakeFlags ? [], ...
    }: {
      cmakeFlags = cmakeFlags ++ [ "-DBUILD_STATIC_LIBS=ON" ];
    });
    zstd = self.zstd.override { enableStatic = true; };
  }).overrideAttrs ({
    postPatch ? "", ...
  }: {
    # abseil (used via protobuf) is built with C++20 std::*_ordering
    # and its headers fail with C++17 ("'partial_ordering' has not
    # been declared in 'std'"). Build only the protobuf plugin with
    # C++20 (whole project with C++20 breaks DataLoadCSV). Not fixed
    # upstream in 3.x.
    postPatch = postPatch + ''
      substituteInPlace plotjuggler_plugins/ParserProtobuf/CMakeLists.txt \
        --replace-fail 'install(TARGETS ProtobufParser' \
                       $'set_target_properties(ProtobufParser PROPERTIES CXX_STANDARD 20)\n  install(TARGETS ProtobufParser'
    '';
  });

  popf = rosSuper.popf.overrideAttrs ({
    nativeBuildInputs ? [], patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Build with C++14 to fix "expected unqualified-id before 'requires'"
      # with gcc16, which defaults to C++20
      (self.fetchpatch2 {
        url = "https://github.com/fmrico/popf/commit/9c47dc9cf1273c9d4746f6b96e07b532baa8585c.patch?full_index=1";
        hash = "sha256-157mp2nLMVFy4Mlh+Lj0asKErNGJT3gZCTzlJljci8U=";
      })
    ];
    nativeBuildInputs = nativeBuildInputs ++ [ self.perl ];
    postPatch = postPatch + ''
      patchShebangs --build src/VALfiles/parsing/fixyywrap
    '';
  });

  python-cmake-module = rosSuper.python-cmake-module.overrideAttrs ({ ... }: let
    python3 = rosSelf.python3;
    libExt = self.stdenv.hostPlatform.extensions.sharedLibrary;
  in {
    pythonExecutable = python3.pythonOnBuildForHost.interpreter;
    pythonLibrary = "${python3}/lib/lib${python3.libPrefix}${libExt}";
    pythonIncludeDir = "${python3}/include/${python3.libPrefix}";
    setupHook = ./python-cmake-module-setup-hook.sh;
    outputs = [ "out" "dev" ];
  });

  # libcap is Linux-only, and realtime_tools already links it under
  # `if(UNIX AND NOT APPLE)` and includes <sys/capability.h> under
  # `#if defined(__unix__)`. Only the Nix dependency needs dropping.
  realtime-tools = rosSuper.realtime-tools.override (optionalAttrs self.stdenv.hostPlatform.isDarwin {
    libcap = null;
  });

  rig-reconfigure = patchExternalProjectGit rosSuper.rig-reconfigure {
    url = "https://github.com/ocornut/imgui.git";
    rev = "v1.89.8-docking";
    fetchgitArgs.hash = "sha256-eY8lRsonPfDRTMCPhInT9rQ6lSaJPsXpkh428OKpTnA=";
  };

  # rmw-cyclonedds-cpp fails to build on MacOS. It must be dropped with override
  # rather than by filtering buildInputs in overrideAttrs, because
  # buildRosPackage adds also its runtime dependencies there and some of them
  # (acl) are not available on Darwin.
  rmw-implementation = (rosSuper.rmw-implementation.override (optionalAttrs self.stdenv.hostPlatform.isDarwin {
    rmw-cyclonedds-cpp = null;
  })).overrideAttrs ({
    propagatedBuildInputs ? [], ...
  }: {
    # The default implementation must be available to all dependent packages
    # at build time.
    propagatedBuildInputs = with rosSelf; [
      rmw-fastrtps-cpp
    ] ++ propagatedBuildInputs;
  });

  ros-gz-sim = rosSuper.ros-gz-sim.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # This launch file attempts to run the gz tool with a Ruby interpreter, but
    # in our case it is an regular executable because it is wrapped.
    postPatch = postPatch + ''
      substituteInPlace launch/gz_sim.launch.py.in \
        --replace-fail "'ruby ' + get_executable_path('gz') + ' sim'" "'gz sim'" \
        --replace-fail "'ruby ' + get_executable_path('ign') + ' gazebo'" "'ign gazebo'"
    '';
  });

  rosidl-default-generators = rosSuper.rosidl-default-generators.overrideAttrs ({
    propagatedBuildInputs ? [], ...
  }: {
    # Add Rust support to all packages
    # FIXME: seems to break nav2-msgs
    # propagatedBuildInputs = propagatedBuildInputs ++ [ rosSelf.rosidl-generator-rs ];
  });

  rosidl-generator-py = rosSuper.rosidl-generator-py.overrideAttrs ({ ... }: {
    setupHook = ./rosidl-generator-py-setup-hook.sh;
  });

  rosidl-generator-rs = rosSuper.rosidl-generator-rs or (rosSelf.callPackage ../pkgs/rosidl-generator-rs { });

  rosx-introspection = rosSuper.rosx-introspection.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Don't download CPM, which is never needed because all
    # dependencies are provided by Nix.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail 'include(cmake/CPM.cmake)' ""
    '';
  });

  rqt-robot-monitor = rosSuper.rqt-robot-monitor.overrideAttrs ({
    postFixup ? "", ...
  }: {
    postFixup = postFixup + ''
      wrapQtApp "$out/lib/rqt_robot_monitor/rqt_robot_monitor"
    '';
  });

  rtabmap-conversions = rosSuper.rtabmap-conversions.overrideAttrs rtabmapPostPatchAarch64;
  rtabmap-msgs = rosSuper.rtabmap-msgs.overrideAttrs rtabmapPostPatchAarch64;
  rtabmap-odom = rosSuper.rtabmap-odom.overrideAttrs rtabmapPostPatchAarch64;
  rtabmap-rviz-plugins = rosSuper.rtabmap-rviz-plugins.overrideAttrs rtabmapPostPatchAarch64;
  rtabmap-slam = rosSuper.rtabmap-slam.overrideAttrs rtabmapPostPatchAarch64;
  rtabmap-sync = rosSuper.rtabmap-sync.overrideAttrs rtabmapPostPatchAarch64;
  rtabmap-viz = rosSuper.rtabmap-viz.overrideAttrs rtabmapPostPatchAarch64;

  # Common overrides for all distros. See also <distro>/overrides.nix.
  rviz2 = rosSuper.rviz2.overrideAttrs ({
    postFixup ? "", meta ? {}, ...
  }: {
    dontWrapQtApps = false;
    postFixup = postFixup + ''
      wrapQtApp "$out/lib/rviz2/rviz2"
    '';
    meta = meta // {
      mainProgram = "rviz2";
    };
  });

  # tango-icon-theme is Linux-only, and tango_icons_vendor exists precisely to
  # supply the icons where it is unavailable: its CMakeLists installs the
  # bundled copy under `if(WIN32 OR APPLE)`. The exec_depend only applies to
  # Linux, so nothing is lost by dropping it on Darwin. Without this,
  # qt-gui and every rqt plugin fail to evaluate.
  tango-icons-vendor = rosSuper.tango-icons-vendor.override (optionalAttrs self.stdenv.hostPlatform.isDarwin {
    tango-icon-theme = null;
  });

  # The build runs uncrustify to check its version and, if that fails, downloads
  # the sources. The host platform's binary can't run when cross-compiling.
  uncrustify-vendor = rosSuper.uncrustify-vendor.overrideAttrs ({
    cmakeFlags ? [], ...
  }: self.lib.optionalAttrs (self.stdenv.buildPlatform != self.stdenv.hostPlatform) {
    cmakeFlags = cmakeFlags ++ [ "-DUNCRUSTIFY=${self.buildPackages.uncrustify}/bin/uncrustify" ];
  });

  # The build gets stuck in an infinite loop with absolute CMAKE_INSTALL_LIBDIR:
  # https://github.com/lagadic/visp/blob/9f1997ad17688c2d104cf2b29b57382c5d0af960/cmake/VISPGenerateConfig.cmake#L46
  # Also has the standard bad assumptions that CMAKE_INSTALL_*DIR is relative.
  visp = rosSuper.visp.overrideAttrs ({
    meta ? {}, ...
  }: {
    meta = meta // {
      broken = true;
    };
  });
}
