# Top level package set
self:
# Distro package set
rosSelf: rosSuper: let
  inherit (rosSelf) lib;
in {
  async-web-server-cpp = rosSuper.async-web-server-cpp.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = [
      # Fix compile errors with Boost >= 1.87
      (self.fetchpatch2 {
        url = "https://github.com/fkie/async_web_server_cpp/pull/8/commits/0aa036c4c3908ef0d9ac85bf623a15906bccaefd.patch?full_index=1";
        hash = "sha256-uZym/R8c4e/Ypo8xGQwGdasuFixjbddX9hzQeNqXIDc=";
      })
    ];
  });

  autoware-adapi-adaptors = rosSuper.autoware-adapi-adaptors.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-behavior-velocity-planner = rosSuper.autoware-behavior-velocity-planner.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-behavior-velocity-planner-common = rosSuper.autoware-behavior-velocity-planner-common.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-behavior-velocity-stop-line-module = rosSuper.autoware-behavior-velocity-stop-line-module.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-ekf-localizer = rosSuper.autoware-ekf-localizer.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    # Fix "error: 'format' is not a member of 'fmt'" with newer fmt
    # versions. Only src/ekf_localizer.cpp is part of this version of
    # the package; filter out the rest and substitute the missing.
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/autowarefoundation/autoware_core/commit/b76c73cf828a7d970c4d18fb0916ac1db1128239.patch?full_index=1";
        hash = "sha256-Z2uLlsG/5HaYGyNSdZDArq3m5FmHO7Lp+tTWmkiIgN0=";
        stripLen = 2;
        excludes = [
          "src/ekf_localizer_node.cpp"
          "src/utils/warning_message.cpp"
          "src/gyro_odometer_diagnostics.cpp"
        ];
      })
    ];
    postPatch = postPatch + ''
      substituteInPlace src/warning_message.cpp src/ekf_module.cpp --replace-fail \
        "#include <fmt/core.h>" \
        "#include <fmt/core.h>
      #include <fmt/format.h>"
    '';
  });

  autoware-gyro-odometer = rosSuper.autoware-gyro-odometer.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # ref. https://github.com/autowarefoundation/autoware_core/pull/1385
    postPatch = postPatch + ''
      substituteInPlace \
        src/gyro_odometer_fusion.cpp \
        --replace-fail "<fmt/core.h>" "<fmt/format.h>"
    '';
  });

  autoware-lanelet2-extension = rosSuper.autoware-lanelet2-extension.overrideAttrs ({
    ...
  }: {
    # Fix false-positive "error: array subscript ... is partly outside
    # array bounds" in lanelet2_io/io_handlers/Serialize.h with gcc16
    env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
  });

  autoware-lanelet2-utils = rosSuper.autoware-lanelet2-utils.overrideAttrs ({
    ...
  }: {
    # Fix false-positive "error: array subscript ... is partly outside
    # array bounds" in lanelet2_io/io_handlers/Serialize.h with gcc16
    env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
  });

  autoware-map-height-fitter = rosSuper.autoware-map-height-fitter.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-map-loader = rosSuper.autoware-map-loader.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-motion-velocity-obstacle-stop-module = rosSuper.autoware-motion-velocity-obstacle-stop-module.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-motion-velocity-planner-common = rosSuper.autoware-motion-velocity-planner-common.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-motion-velocity-planner= rosSuper.autoware-motion-velocity-planner.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  autoware-pose-initializer = rosSuper.autoware-pose-initializer.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # fix "visualization is required but vtk was not found" from PCLConfig.cmake when wrong order
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
        find_package(autoware_cmake REQUIRED)" \
    '';
  });

  azure-iot-sdk-c = rosSuper.azure-iot-sdk-c.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required (VERSION 3.5)" \
        "cmake_minimum_required (VERSION 3.10)"
      substituteInPlace \
        deps/azure-macro-utils-c/CMakeLists.txt \
        deps/umock-c/CMakeLists.txt \
        --replace-fail \
        "cmake_minimum_required(VERSION 2.8.11)" \
        "cmake_minimum_required(VERSION 3.10)"
    '';
  });

  cartographer = rosSuper.cartographer.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Fix "ld.bfd: libcartographer.a(tsdf_2d.cc.o): undefined reference to symbol '_ZN4absl12lts_2026010712log_internal17MakeCheckOpStringImmEEPKcT_T0_S4_'"
    # and "ld.bfd: libcartographer.a(motion_filter.cc.o): undefined reference to symbol '_ZN4absl12lts_2026010712log_internal14LogEveryNState9ShouldLogEi'"
    # (glog's LOG_EVERY_N/CHECK_EQ macros now pull in absl's logging implementation)
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "absl::utility" \
        "absl::utility absl::log_internal_check_op absl::log_internal_conditions"
    '';
  });

  clips-vendor = lib.patchAmentVendorFile rosSuper.clips-vendor { };

  cras-cpp-common = rosSuper.cras-cpp-common.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix "'SCHAR_MIN' was not declared in this scope" caused by missing
      # #include <climits>.
      # https://github.com/ctu-vras/ros-utils/pull/18
      (self.fetchpatch2 {
        url = "https://github.com/ctu-vras/ros-utils/commit/21057532555a5735e5287f46d0704c523f3e91ee.patch?full_index=1";
        hash = "sha256-kUMzJhtgVkebRI+nOHalVHb8Cdae3vbOCdutQ9sJhEM=";
        relative = "cras_cpp_common";
      })
    ];
  });

  cyclonedds = rosSuper.cyclonedds.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = [
      # Fix paths in pkg-config file
      # https://github.com/eclipse-cyclonedds/cyclonedds/pull/1453
      (self.fetchpatch2 {
        url = "https://github.com/eclipse-cyclonedds/cyclonedds/commit/3ff967e32b8078d497a8b9c70735849c04eaebf6.patch?full_index=1";
        hash = "sha256-j1NXVjtVfN+eIBK8S7Kx/70gJrkrirFi83ZFXBuHZfA=";
      })
    ];
  });

  domain-bridge = rosSuper.domain-bridge.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Don't use rosbag2_cpp/typesupport_helpers.hpp for Jazzy and later
      # https://github.com/ros2/domain_bridge/pull/89
      (self.fetchpatch2 {
        url = "https://github.com/ros2/domain_bridge/commit/4abe8a63ba82c816ccb46ec67bc89b05ff842604.patch?full_index=1";
        hash = "sha256-GVMGWs8e/sT3awBtyQWAzEkPiLJ05ot1+PSVEhj4hZk=";
      })
    ];
  });

  easynav-mpc-controller = rosSuper.easynav-mpc-controller.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    buildInputs = buildInputs ++ [ self.nlopt ];
  });

  ecl-build = rosSuper.ecl-build.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace cmake/cotire.cmake --replace-fail \
        "cmake_minimum_required(VERSION 2.8.12)" \
        "cmake_minimum_required(VERSION 3.5)"
    '';
  });

  event-image-reconstruction-fibar = rosSuper.event-image-reconstruction-fibar.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Remove unused include of rosbag2_cpp/typesupport_helpers.hpp
      # https://github.com/ros-event-camera/event_image_reconstruction_fibar/pull/6
      (self.fetchpatch2 {
        url = "https://github.com/ros-event-camera/event_image_reconstruction_fibar/commit/7f296ace2dcde06a6384425af3f4e8e7ad8eacd4.patch?full_index=1";
        hash = "sha256-GPd19YyZP8PkpcK89alg0oPWat/eRCYep+75IiQxHl0=";
      })
    ];
  });

  ffw-robot-manager = rosSuper.ffw-robot-manager.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # ref. https://github.com/ROBOTIS-GIT/ai_worker/pull/88
      (self.fetchpatch2 {
        url = "https://github.com/nim65s/ai_worker/commit/ff57978c1234454b41263165ce3b354f564fe33a.patch?full_index=1";
        hash = "sha256-PTDVhT0rsvcRSZ+/TqUTAA2g2FvlWiUE9Pid5wXCYRo=";
        stripLen = 1;
      })
    ];
  });

  foxglove-bridge = rosSuper.foxglove-bridge.overrideAttrs({
    postPatch ? "", ...
  }: {
    postPatch = let
      # SDK version from
      # https://github.com/foxglove/foxglove-sdk/blob/main/ros/src/foxglove_bridge/CMakeLists.txt.
      # If the version doesn't match, cmake fails with "Hash mismatch"
      # and we can fix it here.
      FOXGLOVE_SDK_VERSION = "0.33.0";
      systemToPlatform = {
        "x86_64-linux" = "x86_64-unknown-linux-gnu";
        "aarch64-linux" = "aarch64-unknown-linux-gnu";
        "x86_64-darwin" = "x86_64-apple-darwin";
        "aarch64-darwin" = "aarch64-apple-darwin";
      };
      systemToHash = {
        "x86_64-linux" = "sha256-U+8f876HmoY6r0H4h613e7JjKClL1y4r+DNNRFjUatQ=";
        "aarch64-linux" = "sha256-tEm36BaIf3/5uE7FLqo3mLJFuTaiFxOt9Fa2qCAZawI=";
        "x86_64-darwin" = "sha256-iyOtJ/FCdzYTxUP8cSL63s0q1Ai4HuFpsfU0nmDwQnw=";
        "aarch64-darwin" = "sha256-YOv/kEBJ3GwW2JNZge4Rb0kOHH0ZPlyLukMGXxflyuo=";
      };
      FOXGLOVE_SDK_PLATFORM = systemToPlatform.${self.stdenv.hostPlatform.system};
      sdk = self.fetchurl {
        url = "https://github.com/foxglove/foxglove-sdk/releases/download/sdk%2Fv${FOXGLOVE_SDK_VERSION}/foxglove-v${FOXGLOVE_SDK_VERSION}-cpp-${FOXGLOVE_SDK_PLATFORM}.zip";
        hash = systemToHash.${self.stdenv.hostPlatform.system};
      };
    in
      # Does their CMakeLists.txt support cross compilation?
      postPatch + ''
        substituteInPlace CMakeLists.txt --replace-fail \
          'https://github.com/foxglove/foxglove-sdk/releases/download/sdk%2Fv''${FOXGLOVE_SDK_VERSION}/foxglove-v''${FOXGLOVE_SDK_VERSION}-cpp-''${FOXGLOVE_SDK_PLATFORM}.zip' \
          ${sdk}
      '';
  });

  fuse-core = rosSuper.fuse-core.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/locusrobotics/fuse/pull/424
    postPatch = postPatch + ''
      substituteInPlace \
        include/fuse_core/graph.hpp \
        include/fuse_core/message_buffer.hpp \
        include/fuse_core/transaction.hpp \
        include/fuse_core/timestamp_manager.hpp \
          --replace-fail \
            "#include <boost/range/any_range.hpp>" \
            "#include <boost/type_traits/add_const.hpp>
             #include <boost/range/any_range.hpp>"
    '';
  });

  fusioncore-ros = rosSuper.fusioncore-ros.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    # Nixpkgs contains newer proj than Ubuntu and it requires sqlite
    buildInputs = buildInputs ++ [ self.sqlite ];
  });

  google-benchmark-vendor = lib.patchExternalProjectGit rosSuper.google-benchmark-vendor {
    url = "https://github.com/google/benchmark.git";
    rev = "344117638c8ff7e239044fd0fa7085839fc03021";
    fetchgitArgs.hash = "sha256-gztnxui9Fe/FTieMjdvfJjWHjkImtlsHn6fM1FruyME=";
  };

  gtsam = rosSuper.gtsam.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = [
      # https://github.com/borglab/gtsam/pull/2232 merged upstream
      (self.fetchpatch2 {
        name = "allow-next-patch.patch";
        url = "https://github.com/borglab/gtsam/commit/7b96d1e32525dbb123653058e1aab4e82270a782.patch?full_index=1";
        hash = "sha256-WFyKG3tJ1XoZsIMPbE2VkR+hHdChjw1IHSSXlOR7OZ8=";
        includes = [ "cmake/HandleBoost.cmake" ];
      })
      (self.fetchpatch2 {
        name = "drop-boost-system.patch";
        url = "https://github.com/borglab/gtsam/commit/a0592a6b5ab161194da1b162caaedda78ef3f2bf.patch?full_index=1";
        hash = "sha256-S9YI8/MVthAuuBl3DRR8JCTxTw5Hi+hVz41T95APDu4=";
      })
    ];
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt gtsam/3rdparty/metis/CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.0)" \
        "cmake_minimum_required(VERSION 3.5)"
    '';
  });

  gz-cmake-vendor = lib.patchGzAmentVendorGit rosSuper.gz-cmake-vendor { };

  gz-common-vendor = (lib.patchGzAmentVendorGit rosSuper.gz-common-vendor {
    patchesFor.gz_common_vendor = [
      (self.fetchpatch2 {
        # Replace FreeImage dependency with stb (#725 updated for Jazzy 2026-08-29)
        url = "https://github.com/wentasah/gz-common/commit/6a6f8421dc1a69453c385248d146a5d5f15fb448.patch?full_index=1";
        hash = "sha256-pytShFFdL/R+T3Ye3t6hbenmPa5wn6L78wS+A7KczV0=";
      })
    ];
  }).overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    # https://github.com/gazebo-release/gz_common_vendor/pull/2
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  gz-dartsim-vendor = lib.patchAmentVendorGit rosSuper.gz-dartsim-vendor {
    patchesFor.gz_dartsim_vendor = [
      # Fix "implicit capture of 'this' via '[=]' is deprecated in C++20"
      (self.fetchpatch2 {
        url = "https://github.com/dartsim/dart/commit/26506c6d530bb62cc5712056f714b57df0739b4a.patch?full_index=1";
        hash = "sha256-5Bcn3tmv/ugvdIYa6vG+LoYjDGXKRpcPVhKpp578y0Y=";
        # Does not apply to 6.13.2, see the local patch below
        excludes = [ "dart/optimizer/Function.cpp" ];
      })
      ./gz-dartsim-vendor/dart-function-capture-this.patch
    ];
  };

  gz-fuel-tools-vendor = lib.patchGzAmentVendorGit rosSuper.gz-fuel-tools-vendor { };

  gz-gui-vendor = (lib.patchGzAmentVendorGit rosSuper.gz-gui-vendor { }).overrideAttrs ({
    postInstall ? "", ...
  }: {
    # "RPATH of binary libGrid3D.so contains a forbidden reference to
    # /build/" (see https://github.com/gazebosim/gz-gui/issues/627).
    postInstall = postInstall + ''
      ${self.patchelf}/bin/patchelf --remove-rpath $out/lib*/gz-gui-8/plugins/libGrid3D.so
    '';
  });

  gz-launch-vendor = lib.patchGzAmentVendorGit rosSuper.gz-launch-vendor {
    patchesFor.gz_launch_vendor = [
      # Fix compatibility with protobuf v30 (cpp 6.30.0)
      (self.fetchpatch2 {
        url = "https://github.com/gazebosim/gz-launch/commit/d7f31ba187c370f6798fd92fe09726140e568cdf.patch?full_index=1";
        hash = "sha256-arAh7sj/+cLtKASUs8JFuffHhNpwgMzNdrflvvGVGG8=";
      })
    ];
  };

  gz-math-vendor = lib.patchGzAmentVendorGit rosSuper.gz-math-vendor { };

  gz-msgs-vendor = lib.patchGzAmentVendorGit rosSuper.gz-msgs-vendor { };

  gz-ogre-next-vendor = (rosSelf.lib.patchAmentVendorGit rosSuper.gz-ogre-next-vendor {
    # https://github.com/OGRECave/ogre-next/pull/562
    patchesFor.gz_ogre_next_vendor = [
      (self.fetchpatch2 {
        # Add simple implementation for STBIImageCodec::magicNumberToFileExt()
        url = "https://github.com/OGRECave/ogre-next/commit/98c9095c6e288fceb59ccb3504d9127d88eb1b51.patch?full_index=1";
        hash = "sha256-Zw6pFjHbDezbO79SLD/yo9tblgph1PKH58PV7r1dcZM=";
      })
      (self.fetchpatch2 {
        # Fix loading of images in STBICodec
        url = "https://github.com/OGRECave/ogre-next/commit/37d4876eb71c70b9eb3464e5b72c6e6d6be03232.patch?full_index=1";
        hash = "sha256-MgqoU9cw0vJcgI7hLuqlVRFdmOTwmQ93FBTgzDl69hg=";
      })
      (self.fetchpatch2 {
        # Handle row padding correctly for 1, 2 and 4-channel images in STBICodec
        url = "https://github.com/OGRECave/ogre-next/commit/96a3bb016b2c9b4f9cca9df1a65d619220e21d78.patch?full_index=1";
        hash = "sha256-Mczkta9SUSKs6HpQ9L/59dLxaqfBEGcIqSI9qPUUH34=";
      })
      (self.fetchpatch2 {
        # Fix STLAllocator compatibility with GCC 15 and modern C++ standards
        url = "https://github.com/wentasah/ogre-next/commit/45f449741b3283b43bec6572db8ad6d7af9b2efa.patch?full_index=1";
        hash = "sha256-Hs+seuQrQZY9G6H4NqV4QVevtDyBzd+qMyvxIK+buBI=";
      })
      (self.fetchpatch2 {
        # Fix RGB channel swap in STBICodec RGB-to-RGBA conversion
        # https://github.com/OGRECave/ogre-next/pull/567
        url = "https://github.com/OGRECave/ogre-next/commit/960aabcda2f0ba5d2281d742506aab3e3e91b396.patch?full_index=1";
        hash = "sha256-WU/91+H7z8bUzFc0XH2zGc3Yv7Th0beVxdRFy9JWpDo=";
      })
    ];
  }).overrideAttrs(({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail 'CMAKE_ARGS' 'CMAKE_ARGS -DOGRE_CONFIG_ENABLE_STBI:BOOL=ON'
    '';
    dontFixCmake = true;
  }));

  gz-physics-vendor = lib.patchGzAmentVendorGit rosSuper.gz-physics-vendor { };

  gz-plugin-vendor = lib.patchGzAmentVendorGit rosSuper.gz-plugin-vendor { };

  gz-rendering-vendor = lib.patchGzAmentVendorGit rosSuper.gz-rendering-vendor { };

  gz-sensors-vendor = lib.patchGzAmentVendorGit rosSuper.gz-sensors-vendor { };

  gz-sim-vendor = lib.patchGzAmentVendorGit rosSuper.gz-sim-vendor { };

  gz-tools-vendor = (lib.patchGzAmentVendorGit rosSuper.gz-tools-vendor { }).overrideAttrs({
    nativeBuildInputs ? [],
    propagatedNativeBuildInputs ? [],
    qtWrapperArgs ? [],
    postFixup ? "", ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.qt5.wrapQtAppsHook ];
    propagatedNativeBuildInputs = propagatedNativeBuildInputs ++ [
      self.qt5.qtquickcontrols2
      self.qt5.qtgraphicaleffects
      self.pkg-config
    ];
    qtWrapperArgs = qtWrapperArgs ++ [
      # Gazebo is currently broken on Wayland
      # https://gazebosim.org/docs/ionic/troubleshooting/#wayland-issues
      "--set-default QT_QPA_PLATFORM xcb"
    ];
    postFixup = postFixup + ''
      wrapQtApp "$out/bin/gz"
    '';
  });

  gz-transport-vendor = (lib.patchGzAmentVendorGit rosSuper.gz-transport-vendor { }).overrideAttrs({
    buildInputs ? [], ...
  }: {
    buildInputs = buildInputs ++ [ self.libsodium ];
  });

  gz-utils-vendor = lib.patchGzAmentVendorGit rosSuper.gz-utils-vendor { };

  iceoryx-hoofs = rosSuper.iceoryx-hoofs.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/eclipse-iceoryx/iceoryx/commit/acc1e979a2d5ca30737efb077b00b42f1c4a8429.patch?full_index=1";
        hash = "sha256-M2ItntTMGqH6YkUNMEF0opJobyqgbZq62vBkyWxxol0=";
        stripLen = 1;
      })
    ];
  });

  imu-filter-madgwick = rosSuper.imu-filter-madgwick.overrideAttrs ({
    meta ? {}, ...
  }: {
    # package.xml only says "GPL", without specifying the version
    # https://github.com/CCNYRoboticsLab/imu_tools/pull/235
    meta = meta // {
      license = map (l: if l == "GPL" then lib.licenses.gpl3Plus else l) meta.license;
    };
  });

  imu-tools = rosSuper.imu-tools.overrideAttrs ({
    meta ? {}, ...
  }: {
    # package.xml only says "BSD, GPL", without specifying the versions
    # https://github.com/CCNYRoboticsLab/imu_tools/pull/235
    meta = meta // {
      license = lib.concatMap (l: if l == "BSD-&-GPL" then [ lib.licenses.bsd3 lib.licenses.gpl3Plus ] else [ l ]) meta.license;
    };
  });

  int2dds-ffi-vendor = let
    version = "1.0.1";
  in
    (lib.patchVendorUrl rosSuper.int2dds-ffi-vendor {
      originalUrl = "\${INT2DDS_FFI_BASE_URL}/\${_asset}";
      url = "https://github.com/IntellectusCorp/int2DDS/releases/download/v${version}/int2dds-${version}-linux-x86_64.tar.gz";
      hash = "sha256-mv2c3dHMZhPQyF+nqxB97AYGihu5Oq4u5wGZxU+7WEo=";
    }).overrideAttrs ({
      postPatch ? "", ...
    }: {
      postPatch = postPatch + ''
        # Fail if the version in CMakeLists.txt doesn't match the one in the URL above.
        # See https://github.com/IntellectusCorp/rmw_int2dds/blob/humble/int2dds_ffi_vendor/CMakeLists.txt
        substituteInPlace CMakeLists.txt --replace-fail \
          'set(INT2DDS_FFI_VERSION "${version}")' \
          'set(INT2DDS_FFI_VERSION "${version}")'

        substituteInPlace CMakeLists.txt --replace-fail \
          'file(DOWNLOAD "''${_url}"' \
          'file(DOWNLOAD "file://''${_url}"'
      '';
    });

  inverse-dynamics-solver = rosSuper.inverse-dynamics-solver.override { python = self.python3; };

  io-context = rosSuper.io-context.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # fix for asio 1.36: https://github.com/ros-drivers/transport_drivers/pull/113
      (self.fetchpatch2 {
        url = "https://github.com/nim65s/transport_drivers/commit/7be52848f624c82ea720416360d7a754fff65c33.patch?full_index=1";
        hash = "sha256-IYQTlSnJjUvnOp0RbN+1P7C/RclAjouyzmBT9LJpyN4=";
        stripLen = 1;
      })
    ];
  });

  # Fixes build error in autoware-lanelet2-extension:
  # Imported target "lanelet2_maps::lanelet2_maps" includes non-existent path
  #   "/nix/store/85v2zq13fh16v2zy6nyljz7f4caqvrab-ros-humble-lanelet2-maps-1.2.2-r1/include"
  # https://github.com/fzi-forschungszentrum-informatik/Lanelet2/pull/406
  lanelet2-maps = rosSuper.lanelet2-maps.overrideAttrs ({ postPatch ? "", ...}: {
    postPatch = postPatch + ''
      sed -i -e '/mrt_add_library/,+3 d' CMakeLists.txt
    '';
  });

  lely-core-libraries = (lib.patchExternalProjectGit rosSuper.lely-core-libraries {
    url = "https://gitlab.com/lely_industries/lely-core.git";
    rev = "9e3267d26018f6f6babd50786f6ae2af89cc57ea";
    fetchgitArgs = {
      hash = "sha256-A7RsVQwzj59M9+eGTeNt+/yb3rFziJl3fy33K5c36z0=";
      leaveDotGit = true;
    };
  }).overrideAttrs ({
    patches ? [], ...
  }: {
    # Upstream builds with -Werror (hardcoded in configure.ac), which
    # fails with gcc16: "variable 'n' set but not used" in
    # src/io2/can_net.c. Not fixed upstream.
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=unused-but-set-variable" ];
    patches = patches ++ [
      # fix for python 3.14
      # ref. https://github.com/ros-industrial/ros2_canopen/pull/441/changes
      (self.fetchpatch2 {
        url = "https://github.com/ros-industrial/ros2_canopen/commit/56fc4ec3359dbd07f91b5240a13f633df7d2f785.patch?full_index=1";
        stripLen = 1;
        hash = "sha256-Sx9H06E1aOYPzcLNJcyb9y+FxcNbTgSkS5hxDny1IeA=";
      })
    ];

  });

  libphidget22 = lib.patchVendorUrl rosSuper.libphidget22 {
    url = "https://www.phidgets.com/downloads/phidget22/libraries/linux/libphidget22/libphidget22-1.19.20240304.tar.gz";
    hash = "sha256-GpzGMpQ02s/X/XEcGoozzMjigrbqvAu81bcb7QG+36E=";
  };

  libpointmatcher = rosSuper.libpointmatcher.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Fix failing build due to deprecated boost::filesystem functions
      (self.fetchpatch2 {
        url = "https://github.com/norlab-ulaval/libpointmatcher/commit/74435b8f434ffd36aab1c7f309facbe2911403df.patch?full_index=1";
        hash = "sha256-U0I5UuJoNtKzNSKriWaiGHr79Y9QWe3Pf1y77YJvaK8=";
      })
    ];
    # https://github.com/norlab-ulaval/libpointmatcher/pull/614
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail "system program_options" "program_options"
    '';
  });

  librealsense2 = (lib.pipe rosSuper.librealsense2 [
    (pkg: lib.patchExternalProjectGit pkg {
      file = "CMake/external_libcurl.cmake";
      originalUrl = ''"https://github.com/curl/curl.git"'';
      url = "https://github.com/curl/curl.git";
      originalRev = ''"curl-8_8_0"'';
      rev = "curl-8_8_0";
      fetchgitArgs.hash = "sha256-MjB6k8mDJypyuh6BN2hxy2My7/DfImjw+5iI729snBg=";
    })
    (pkg: lib.patchVendorUrl pkg {
      file = "CMake/external_sqlite3.cmake";
      url = "https://sqlite.org/2025/sqlite-amalgamation-3490100.zip";
      hash = "sha256-bOvR2EA/xYww6Tk5skbz5uWNB2WlzVBUbxbAD9gF0sM=";
    })
    (pkg: lib.patchExternalProjectGit pkg {
      file = "CMake/external_yaml_cpp.cmake";
      url = "https://github.com/jbeder/yaml-cpp.git";
      rev = "yaml-cpp-0.7.0";
      fetchgitArgs.hash = "sha256-2tFWccifn0c2lU/U1WNg2FHrBohjx8CXMllPJCevaNk=";
    })
  ]).overrideAttrs ({
    buildInputs ? [], patches ? [], postPatch ? "", ...
  }: {
    buildInputs = buildInputs ++ [ self.libdeflate self.nlohmann_json ];
    # Allow use of system libdeflate
    # ref. https://github.com/realsenseai/librealsense/pull/15824
    patches = patches ++ [(self.fetchpatch2 {
      url = "https://github.com/nim65s/librealsense/commit/b1b7124407e030d0abf031ff84fe47ebdb67455b.patch?full_index=1";
      hash = "sha256-VXnJ2VndMl5bOP1EEmmL1YYG/gOfmg+mbncbl5ywyok=";
    })];
    postPatch = postPatch + ''
      # Get rid of nlohmann_json vendoring
      substituteInPlace third-party/CMakeLists.txt \
        --replace-fail 'include(CMake/external_json.cmake)' ""
      substituteInPlace CMake/external_fastcdr.cmake \
        --replace-fail ''\'''${CMAKE_BINARY_DIR}/third-party/fastcdr' '${fetchTarball {
          url = "https://github.com/eProsima/Fast-CDR/archive/refs/tags/v1.0.25.tar.gz";
          sha256 = "sha256:14v85zj5b5fnswhkpps09jk68w6miad8zbhlp625d2kj0yfw4cyp";
        }}'
      # If the command below fails, update the above command!
      substituteInPlace CMake/external_fastcdr.cmake \
        --replace-fail '--branch v1.0.25' 'see the comment'
      # https://github.com/realsenseai/librealsense/issues/15120#issuecomment-4586244495
      substituteInPlace third-party/realsense-file/CMakeLists.txt \
        --replace-fail '$<$<COMPILE_LANGUAGE:C>:-include stdint.h>' ""
    '';
  });

  magic-enum = rosSuper.magic-enum.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    # Upstream's GenPkgConfig.cmake module requires CMAKE_INSTALL_INCLUDEDIR to
    # be a relative path, but nixpkgs' cmake setup hook sets it to an absolute
    # path to support split outputs. Override it back to a relative path.
    cmakeFlags = cmakeFlags ++ [ "-DCMAKE_INSTALL_INCLUDEDIR=include" ];
  });

  mcap-vendor = lib.patchVendorUrl rosSuper.mcap-vendor {
    url = "https://github.com/foxglove/mcap/archive/refs/tags/releases/cpp/v1.3.1.tar.gz";
    hash = "sha256-JCTITBfe8WrEBhWX0rkqLdnHN6qXidUCj1Xz0fmPnac=";
  };

  mimick-vendor = (lib.patchAmentVendorGit rosSuper.mimick-vendor { }).overrideAttrs({ ... }: {
    # Remove once https://github.com/Snaipe/Mimick/commit/321fcc74c1828e73af72cd75460857e1a3a549b9
    # propagates to a ROS release
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=cpp" ];
  });

  mola-sm-loop-closure = (lib.patchExternalProjectGit (lib.patchExternalProjectGit rosSuper.mola-sm-loop-closure {
    file = "third_party/robin/cmake/DownloadExternal.cmake";
    url = "https://github.com/MIT-SPARK/pmc.git";
    rev = "4bbd40ababd8e925c4e1845c509173afe766b443";
    fetchgitArgs = {
      hash = "sha256-KZZu66von80tufVeemBuhV10Roda2XZ/DRPrdtziInM=";
      # pmc uses -Wno-format, which conflicts with nixpkgs hardening's
      # -Wformat-security (requires -Wformat to be active)
      postFetch = ''
        substituteInPlace $out/CMakeLists.txt \
          --replace-fail "-Wno-format" "-Wformat"
      '';
    };
  }) {
    file = "third_party/robin/cmake/DownloadExternal.cmake";
    url = "https://github.com/mpoeter/xenium";
    originalRev = "main";
    rev = "1c449ae953ce2a440b0d16c5ed1181d2754860ab";
    fetchgitArgs.hash = "sha256-rd7Qb85xyrqm3GWwIUns56jIo62kBTRmXf2UfuUXNR0=";
  });

  mola-state-estimation-smoother = rosSuper.mola-state-estimation-smoother.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    # mola_kernel's DiagnosticsOutput has a user-declared default
    # constructor, so it is not an aggregate in C++20 (the gcc16
    # default) and brace-initialization fails with "cannot convert
    # '<brace-enclosed initializer list>' to 'const
    # mola::ExecutableBase::DiagnosticsOutput&'". Not fixed upstream.
    cmakeFlags = cmakeFlags ++ [ "-DCMAKE_CXX_STANDARD=17" ];
  });

  mola-viz-imgui = rosSuper.mola-viz-imgui.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    # mrpt/imgui/CImGuiSceneView.h calls raw GL functions (e.g.
    # glBindFramebuffer) assuming the including translation unit already
    # declared their prototypes. GLFW's <GL/gl.h> pulls in <GL/glext.h>
    # before mrpt/opengl/opengl_api.h gets a chance to define
    # GL_GLEXT_PROTOTYPES, so glext.h's header guard makes it a no-op the
    # second time around. Define the macro globally so the first inclusion
    # already declares the prototypes.
    # See https://github.com/MOLAorg/mola/issues/239
    cmakeFlags = cmakeFlags ++ [ "-DCMAKE_CXX_FLAGS=-DGL_GLEXT_PROTOTYPES=1" ];
  });

  motion-capture-tracking = rosSuper.motion-capture-tracking.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace src/motion_capture_tracking_node.cpp \
        --replace-fail "<fmt/core.h>" "<fmt/format.h>"
    '';
  });

  moveit-core = rosSuper.moveit-core.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      # Remove workaround for Ubuntu-specific dependency hell issue
      substituteInPlace CMakeLists.txt --replace-fail \
        'find_package(octomap 1.9.7...<1.10.0 REQUIRED)' \
        'find_package(octomap REQUIRED)'

      # https://github.com/moveit/moveit2/pull/3727
      substituteInPlace ConfigExtras.cmake --replace-fail "  system" ""
    '';
  });

  moveit-kinematics = rosSuper.moveit-kinematics.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail "system" ""
    '';
  });

  moveit-planners-ompl = rosSuper.moveit-planners-ompl.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail " system" ""
    '';
  });

  moveit-ros-control-interface = rosSuper.moveit-ros-control-interface.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail \
        "Boost REQUIRED COMPONENTS system thread" \
        "Boost REQUIRED COMPONENTS thread"
    '';
  });

  moveit-ros-move-group = rosSuper.moveit-ros-move-group.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail " system" ""
    '';
  });

  moveit-ros-occupancy-map-monitor = rosSuper.moveit-ros-occupancy-map-monitor.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Remove workaround for Ubuntu-specific dependency hell issue
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        'find_package(octomap 1.9.7...<1.10.0 REQUIRED)' \
        'find_package(octomap REQUIRED)'
    '';
  });

  moveit-ros-planning = rosSuper.moveit-ros-planning.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail " system" ""
    '';
  });

  moveit-ros-planning-interface = rosSuper.moveit-ros-planning-interface.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail " system" ""
    '';
  });

  moveit-ros-visualization = rosSuper.moveit-ros-visualization.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail " system" ""
    '';
  });

  moveit-ros-warehouse = rosSuper.moveit-ros-warehouse.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake --replace-fail " system" ""
    '';
  });

  moveit-setup-framework = rosSuper.moveit-setup-framework.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Add missing #include <fmt/ranges.h>
      (self.fetchpatch2 {
        url = "https://github.com/moveit/moveit2/commit/b3c23c989ff45c66ec692a71535330b42be09879.patch?full_index=1";
        hash = "sha256-lETKOTjyioqajQ5d5KEPMUUmdJ60l5fQBCz1sWEuTr8=";
        includes = [ "src/urdf_config.cpp" ];
        stripLen = 2;
      })
    ];
  });

  mp-units-vendor = lib.patchAmentVendorGit rosSuper.mp-units-vendor {};

  mqtt-client = rosSuper.mqtt-client.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace include/mqtt_client/MqttClient.hpp --replace-fail \
        "#include <fmt/format.h>" \
        "#include <fmt/format.h>
         #include <fmt/ranges.h>"
    '';
  });

  mrpt-containers = rosSuper.mrpt-containers.overrideAttrs ({
    buildInputs ? [], nativeBuildInputs ? [], ...
  }: {
    # Don't use vendored libfyaml
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
    buildInputs = buildInputs ++ [ self.libfyaml ];
  });

  mrpt-gui = rosSuper.mrpt-gui.overrideAttrs ({
    buildInputs ? [], nativeBuildInputs ? [], ...
  }: {
    # Add dependencies for vendored nanogui
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
    buildInputs = buildInputs ++ [ self.wayland-scanner ];
  });

  mrpt-io = rosSuper.mrpt-io.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    # Don't use built-in zlib
    buildInputs = buildInputs ++ [ self.zlib ];
  });

  mrpt-maps = rosSuper.mrpt-maps.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    # Don't use vendored octomap
    buildInputs = buildInputs ++ [ self.octomap ];
  });

  mrpt-viz = rosSuper.mrpt-viz.overrideAttrs ({
    buildInputs ? [], nativeBuildInputs ? [], ...
  }: {
    # Don't use vendored assimp
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
    buildInputs = buildInputs ++ [ self.assimp ];
  });

  mrt-cmake-modules = rosSuper.mrt-cmake-modules.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # drop boost system
      # ref. https://github.com/KIT-MRT/mrt_cmake_modules/pull/41
      (self.fetchpatch2 {
        url = "https://github.com/KIT-MRT/mrt_cmake_modules/commit/332c1d733336c6ed5c8c2c8e21146e75d8c7f565.patch?full_index=1";
        hash = "sha256-oNmIPw7SaDGFQyBPUyMzg8mgSc49MyjuBMya0Odmqfs=";
      })
    ];
  });

  nav2-behavior-tree = rosSuper.nav2-behavior-tree.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [
      "-Wno-error=array-bounds"
      "-Wno-error=uninitialized"
      "-Wno-error=free-nonheap-object"
      "-Wno-error=null-dereference"
    ];
  });

  nav2-collision-monitor = rosSuper.nav2-collision-monitor.overrideAttrs({
    CXXFLAGS ? "", ...
  }: {
    CXXFLAGS = "${CXXFLAGS} -Wno-error=overloaded-virtual";
  });

  nav2-costmap-2d = rosSuper.nav2-costmap-2d.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
  });

  nav2-mppi-controller = (rosSuper.nav2-mppi-controller.override {
    xtensor = (self.xtensor.override {
      xtl = self.xtl.overrideAttrs (finalAttrs: previousAttrs: {
        version = "0.7.7";
        src = self.fetchFromGitHub {
          owner = "xtensor-stack";
          repo = "xtl";
          rev = finalAttrs.version;
          hash = "sha256-f8qYh8ibC/ToHsUv3OF1ujzt3fUe7kW9cNpGyLqsgqw=";
        };
        postPatch = (previousAttrs.postPatch or "") + ''
          substituteInPlace test/CMakeLists.txt --replace-fail \
            "cmake_minimum_required(VERSION 3.1)" \
            "cmake_minimum_required(VERSION 3.5)"
        '';
      });
    }).overrideAttrs (finalAttrs: previousAttrs: {
      version = "0.25.0";
      src = self.fetchFromGitHub {
        owner = "xtensor-stack";
        repo = "xtensor";
        tag = finalAttrs.version;
        hash = "sha256-hVfdtYcJ6mzqj0AUu6QF9aVKQGYKd45RngY6UN3yOH5=";
      };
    });
  }).overrideAttrs({
    CXXFLAGS ? "", ...
  }: {
    CXXFLAGS = "${CXXFLAGS} -Wno-error=maybe-uninitialized";
  });

  nav2-navfn-planner = rosSuper.nav2-navfn-planner.overrideAttrs({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix "variable 'k' set but not used [-Werror=unused-but-set-variable]"
      # with gcc16.
      # https://github.com/ros-navigation/navigation2/pull/6917
      (self.fetchpatch2 {
        url = "https://github.com/ros-navigation/navigation2/commit/ef4fd75c135ce4b8fcdb74a6a19ea9160b244e90.patch?full_index=1";
        hash = "sha256-4j3ZPY990J2IwIj0RwIRkAP/B5ipdQFvQMlul25my4A=";
        relative = "nav2_navfn_planner";
      })
    ];
  });

  nav2-rviz-plugins = rosSuper.nav2-rviz-plugins.overrideAttrs({
    patches ? [], ...
  }: {
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/ros-navigation/navigation2/commit/e6f500e5b7528737f4a883598293b62c72c83946.patch?full_index=1";
        hash = "sha256-cAlbj3YaiRGv9KaDKyJcxgDu8DeWeXNqFOJMRBIvcJo=";
        stripLen = 1;
      })
    ];
  });

  nebula-continental = rosSuper.nebula-continental.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    # abseil (included via nebula_core_ros) is built with C++20
    # std::*_ordering and its headers fail with autoware_package()'s
    # default C++17 ("'partial_ordering' has not been declared in 'std'").
    cmakeFlags = cmakeFlags ++ [ "-DCMAKE_CXX_STANDARD=20" ];
  });

  nebula-hesai = rosSuper.nebula-hesai.overrideAttrs ({
    cmakeFlags ? [], ...
  }: {
    # abseil (included via nebula_core_ros) is built with C++20
    # std::*_ordering and its headers fail with autoware_package()'s
    # default C++17 ("'partial_ordering' has not been declared in 'std'").
    cmakeFlags = cmakeFlags ++ [ "-DCMAKE_CXX_STANDARD=20" ];
  });

  nlohmann-json-schema-validator-vendor = (lib.patchExternalProjectGit rosSuper.nlohmann-json-schema-validator-vendor {
    url = "https://github.com/pboettch/json-schema-validator.git";
    rev = "5ef4f903af055550e06955973a193e17efded896";
    revVariable = "nlohmann_json_schema_validator_version";
    fetchgitArgs.hash = "sha256-b02OFUx0BxUA6HN6IaacSg1t3RP4o7NND7X0U635W8U=";
  }).overrideAttrs ({
    postPatch ? "", ...
  }: {
    # The second sed fixes build with recent nlohmann_json. It's equivalent to
    # https://github.com/pboettch/json-schema-validator/pull/276, which doesn't
    # apply to this version.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "CMAKE_ARGS" \
        "COMMAND sed -i \"s|cmake_minimum_required(VERSION 3.2)|cmake_minimum_required(VERSION 3.10)|\" CMakeLists.txt
         COMMAND sed -i \"s|for (auto &schema_type : attr.value())|for (std::string schema_type : attr.value())|\" src/json-validator.cpp
         CMAKE_ARGS"
    '';
  });

  nobleo-socketcan-bridge = rosSuper.nobleo-socketcan-bridge.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Fix "'write' was not declared in this scope" caused by missing
    # #include <unistd.h>. Not fixed upstream yet.
    postPatch = postPatch + ''
      substituteInPlace src/socketcan_bridge.cpp \
        --replace-fail '#include <sys/socket.h>' $'#include <sys/socket.h>\n#include <unistd.h>'
    '';
  });

  octomap = rosSuper.octomap.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # fix build with gcc16, remove ciso646 header
      (self.fetchpatch2 {
        url = "https://github.com/OctoMap/octomap/commit/21a8871d7bbd0aa13c73bbdb4e128821d8279af4.patch?full_index=1";
        hash = "sha256-pXUtKxtEm6e7i9hi3i1ZgZyjP5ynH3pDUY3k3SmUXPg=";
        stripLen = 1;
      })
    ];
    postPatch = postPatch + ''
      # Upstream removed this include in d7e54ca, but that patch does not apply
      substituteInPlace src/Pointcloud.cpp --replace-fail '#include <ciso646>' ""
    '';
  });

  # Fix other off-highway-* packages which need ros-environment
  # https://github.com/bosch-engineering/off_highway_sensor_drivers/pull/24
  off-highway-can = rosSuper.off-highway-can.overrideAttrs ({
    propagatedNativeBuildInputs ? [], ...
  }: {
    propagatedNativeBuildInputs = propagatedNativeBuildInputs ++ [ rosSelf.ros-environment ];
  });

  ompl = rosSuper.ompl.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # https://github.com/ompl/ompl/pull/1306 merged
      (self.fetchpatch2 {
        url = "https://github.com/ompl/ompl/commit/44eaf82b6e9829d15317884f9b78ab24618c5f6f.patch?full_index=1";
        hash = "sha256-SSC0Uk3ddHwRdv81cY7DRJS9uekYgr2Zv13Yk0bWl2M=";
      })
    ];
  });

  openvdb-vendor = (lib.patchAmentVendorGit rosSuper.openvdb-vendor {}).overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace openvdb_vendor-extras.cmake \
        --replace-fail "\''${openvdb_vendor_DIR}/../../../opt/openvdb_vendor/lib/cmake/OpenVDB" \
                       "$out/lib/cmake/OpenVDB"
    '';
  });

  osqp-vendor = lib.pipe rosSuper.osqp-vendor [
    (pkg: pkg.overrideAttrs ({
      preInstall ? "", postPatch ? "", ...
    }: {
      postPatch = postPatch + ''
        sed -i -e '/UPDATE_COMMAND/ a\PATCH_COMMAND sed -i -e "/cmake_minimum_required/ s/3.2/3.5/" CMakeLists.txt lin_sys/direct/qdldl/qdldl_sources/CMakeLists.txt' \
          CMakeLists.txt
      '';
      # osqp installs into both lib/cmake/ and lib64/cmake/ which is
      # problematic because moveLib64 doesn't attempt to merge overlapping
      # directories but fails instead. Here we do the merge manually.
      preInstall = preInstall + ''
        mkdir -p ./osqp_install/lib/cmake/osqp
        mv ./osqp_install/lib64/cmake/osqp/* ./osqp_install/lib/cmake/osqp
        rm -r ./osqp_install/lib64/cmake
      '';
    }))

    (pkg: lib.patchExternalProjectGit pkg {
      url = "https://github.com/osqp/osqp.git";
      rev = "v0.6.2";
      revVariable = "git_tag";
      fetchgitArgs.hash = "sha256-RYk3zuZrJXPcF27eMhdoZAio4DZ+I+nFaUEg1g/aLNk=";
    })
  ];

  pick-ik = rosSuper.pick-ik.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # ref. https://github.com/PickNikRobotics/pick_ik/pull/84 closed
    postPatch = postPatch + ''
      substituteInPlace \
        src/robot.cpp \
        --replace-fail "<fmt/core.h>" "<fmt/format.h>"
    '';
  });

  plotjuggler-ros = rosSuper.plotjuggler-ros.overrideAttrs ({
    patches ? [], ...
  }: {
    # Apply a commit from https://github.com/PlotJuggler/plotjuggler-ros-plugins/pull/105
    # (and a few commits before it to avoid conflicts).
    patches = patches ++ [
      # add formatting consistent with plotjuggler App
      (self.fetchpatch2 {
        url = "https://github.com/PlotJuggler/plotjuggler-ros-plugins/commit/3b9e06ce35b33792f738afc22397e8aecb9ad691.patch?full_index=1";
        hash = "sha256-yBuHzNwI72BgH/TjVqFooL5neFFzNguh5IgeB4DYCYQ=";
      })
      # new formatting rules
      (self.fetchpatch2 {
        url = "https://github.com/PlotJuggler/plotjuggler-ros-plugins/commit/d3575cbd2ba583f0d3c73973979154bfbba87dad.patch?full_index=1";
        hash = "sha256-NXS+tYoHKjKG3jLEmsALfncuw52ERtZLkx0vA6UUCls=";
      })
      # Replace rosbag2_cpp typesupport helpers with rclcpp typesupport helpers
      # https://github.com/PlotJuggler/plotjuggler-ros-plugins/pull/105
      (self.fetchpatch2 {
        url = "https://github.com/PlotJuggler/plotjuggler-ros-plugins/commit/82b9d41908bc8258d16ba33736bd295b54d8654b.patch?full_index=1";
        hash = "sha256-oMHQTaGyFSRQi84jaCOyOi89cWdZ9lUJyaJ1umoLTRQ=";
      })
    ];
  });

  # Fix "libfl.so.2: undefined reference to `yylex'"
  popf = rosSuper.popf.override {
    # Fix "libfl.so.2: undefined reference to `yylex'"
    flex = self.flex_2_5_35;
  };

  pybind11-json-vendor = lib.patchAmentVendorGit rosSuper.pybind11-json-vendor {
    patchesFor.pybind11_json_vendor = [
      (self.writeText "cmakelist.patch" ''
        --- a/CMakeLists.txt
        +++ b/CMakeLists.txt
        @@ -1,1 +1,1 @@
        -cmake_minimum_required(VERSION 3.4.3)
        +cmake_minimum_required(VERSION 3.10)
      '')
    ];
  };

  rc-genicam-api = rosSuper.rc-genicam-api.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # It's no longer needed to ignore "Error on non-existent target in get_target_property."
    postPatch = postPatch + ''
      substituteInPlace cmake/configure_link_libs.cmake --replace-fail \
        "cmake_policy(SET CMP0045 OLD)" \
        ""
    '';
  });

  rmf-traffic = rosSuper.rmf-traffic.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = [
      # https://github.com/open-rmf/rmf_traffic/pull/131
      (self.fetchpatch2 {
        url = "https://github.com/open-rmf/rmf_traffic/commit/c20b8d71507880387185666c78d105557e5003a9.patch?full_index=1";
        hash = "sha256-2f2jT9Be5f/Bzh5sLxXwmdD+fwtvdoDuBrejlns1GWg=";
        stripLen = 1;
      })
    ];
  });

  robotiq-grippers-sdk-vendor = lib.patchAmentVendorGit rosSuper.robotiq-grippers-sdk-vendor {};

  rosidlcpp-generator-core = rosSuper.rosidlcpp-generator-core.override { fmt = self.fmt_9; };
  rosidlcpp-generator-cpp = rosSuper.rosidlcpp-generator-cpp.override { fmt = self.fmt_9; };
  rosidlcpp-generator-py = rosSuper.rosidlcpp-generator-py.override { fmt = self.fmt_9; };
  rosidlcpp-generator-type-description = rosSuper.rosidlcpp-generator-type-description.override { fmt = self.fmt_9; };

  rosidlcpp-typesupport-fastrtps-c = rosSuper.rosidlcpp-typesupport-fastrtps-c.override { fmt = self.fmt_9; };

  rosidlcpp-typesupport-fastrtps-cpp = rosSuper.rosidlcpp-typesupport-fastrtps-cpp.override { fmt = self.fmt_9; };

  rot-conv = rosSuper.rot-conv.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.3)" \
        "cmake_minimum_required(VERSION 3.10)"\
    '';
  });

  rtabmap = rosSuper.rtabmap.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/introlab/rtabmap/commit/739628aef9cd765025dd2a0b99c8540abe65e808
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "filesystem system" \
        "filesystem"
    '';
  });

  rviz-ogre-vendor = lib.patchAmentVendorGit rosSuper.rviz-ogre-vendor {
    tarSourceArgs.hook = let
      version = "1.79";
      imgui = self.fetchFromGitHub rec {
        name = "${repo}-${version}";
        owner = "ocornut";
        repo = "imgui";
        rev = "v${version}";
        hash = "sha256-GIVhZ8Q7WebfHeKeJdVABXrTT26FOS7updncbv2LRnQ=";
      };
      imguiTar = lib.tarSource { } imgui;
    in ''
      substituteInPlace Components/Overlay/CMakeLists.txt \
        --replace-fail ${lib.escapeShellArg imgui.url} file://${lib.escapeShellArg imguiTar}
      substituteInPlace CMakeLists.txt \
        --replace-fail 'cmake_minimum_required(VERSION 3.3.0)' 'cmake_minimum_required(VERSION 3.5)'
    '';
  };

  rviz-rendering = rosSuper.rviz-rendering.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace src/rviz_rendering/render_system.cpp \
        --replace-fail /opt/rviz_ogre_vendor ""
    '';
  });

  sdformat-vendor = lib.patchGzAmentVendorGit rosSuper.sdformat-vendor { };

  # See also overrides in ros2-overlay.nix.
  shared-queues-vendor = lib.patchVendorUrl rosSuper.shared-queues-vendor {
    url = "https://github.com/cameron314/readerwriterqueue/archive/ef7dfbf553288064347d51b8ac335f1ca489032a.zip";
    sha256 = "sha256-TyFt3d78GidhDGD17KgjAaZl/qvAcGJP8lmu4EOxpYg=";
  };

  sick-safetyscanners-base = rosSuper.sick-safetyscanners-base.overrideAttrs ({
    patches ? [], ...
  }: {
    # Fix build with recent Boost
    # https://github.com/SICKAG/sick_safetyscanners_base/pull/52
    patches = patches ++ map ({ rev, hash }: self.fetchpatch2 {
      url = "https://github.com/SICKAG/sick_safetyscanners_base/commit/${rev}.patch?full_index=1";
      inherit hash;
      excludes = [ ".gitlab-ci.yml" "CHANGELOG.rst" "README.md" ];
    }) [
      { rev = "16d3ee05e2ab4472e5d3d13312edcb9fa40134ea"; hash = "sha256-06dtW8h65QSYY7qvVixh3RjucxEMU7B3Q4wZN8t9Sho="; }
      { rev = "f440d23b127c4f90222fa1e9f1de2950789d1c58"; hash = "sha256-20QbkT4zsHmHabUChMpb/eNvMIfImFolQaT6Rz3QhAY="; }
      { rev = "281b3055f3b6e780c4cf8d57794129f5368a9c2d"; hash = "sha256-cBAfbPMtkjB5RD1INdoG2NHap8v+vuw0wpd5ERwecww="; }
      { rev = "11a5f95bb539b1ac85d77fad65dfbe893d6d2187"; hash = "sha256-AYVGeh0mkjcDTp7jeiD+Umuz1z0aLSNcEWQRAj7/LNc="; }
    ];
  });

  sick-safetyscanners2 = rosSuper.sick-safetyscanners2.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Replace deprecated from_string with make_address_v4
      # https://github.com/SICKAG/sick_safetyscanners2/pull/81
      (self.fetchpatch2 {
        url = "https://github.com/SICKAG/sick_safetyscanners2/commit/c627fd48934f3ede3c60433631b62597d8fd89d7.patch?full_index=1";
        hash = "sha256-La1e4b36NAgBvnAaBObHc/roznzgLISFuMKJgTbbN+o=";
      })
    ];
  });

  slam-toolbox = rosSuper.slam-toolbox.overrideAttrs ({
    postPatch ? "", meta ? {}, ...
  }: {
    # https://github.com/SteveMacenski/slam_toolbox/pull/854
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt lib/karto_sdk/CMakeLists.txt \
        --replace-fail " system" ""
    '';
    # package.xml only says "LGPL", without specifying the version
    # https://github.com/SteveMacenski/slam_toolbox/pull/899
    meta = meta // {
      license = map (l: if l == "LGPL" then lib.licenses.lgpl21Only else l) meta.license;
    };
  });

  small-gicp-vendor = lib.patchAmentVendorGit (rosSuper.small-gicp-vendor.overrideAttrs ({
    patches ? [], propagatedBuildInputs ? [], ...
  }: {
    # Eigen is not declared in package.xml. Without it, small_gicp
    # tries to download it during the build.
    propagatedBuildInputs = propagatedBuildInputs ++ [ self.eigen ];
    patches = patches ++ [
      # small_gicp_vendor: Make the build reproducible (pin master to a commit)
      # https://github.com/FraunhoferIOSB/multisensor_calibration/pull/23
      (self.fetchpatch2 {
        url = "https://github.com/FraunhoferIOSB/multisensor_calibration/commit/6c70d73ceab40704306303ced30661f2ca4d736b.patch?full_index=1";
        hash = "sha256-J/HY8aOR+zPU5TBvQsqjv6TbgmTwKlcitKI8rTt86gY=";
        stripLen = 1;
      })
    ];
  })) { };

  spatio-temporal-voxel-layer = rosSuper.spatio-temporal-voxel-layer.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # boost removed in https://github.com/SteveMacenski/spatio_temporal_voxel_layer/pull/356
    # but that does not apply cleanly
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail "COMPONENTS system thread" "COMPONENTS thread"
    '';
  });

  tobas-control-system = rosSuper.tobas-control-system.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Debian names the library libqwt-qt5 and installs headers to
    # include/qwt/, nixpkgs uses libqwt and include/ directly.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail "NAMES qwt-qt5" "NAMES qwt"
      substituteInPlace include/tobas_control_system/rotors_viewer/speedmeter.hpp \
          src/rotors_viewer/speedmeter.cpp \
        --replace-fail "#include <qwt/" "#include <"
    '';
  });

  tobas-linux = rosSuper.tobas-linux.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Fix "'_SC_PAGESIZE' was not declared in this scope" caused by
    # missing #include <unistd.h>. Not fixed upstream.
    postPatch = postPatch + ''
      substituteInPlace src/memory_lock.cpp --replace-fail \
        "#include <malloc.h>" \
        $'#include <malloc.h>\n#include <unistd.h>'
    '';
  });

  tobas-trajectory-generation = rosSuper.tobas-trajectory-generation.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Fix "variable 'iter' set but not used" (-Werror) with gcc16 in
    # release builds (it is only used under #ifndef NDEBUG). Not fixed
    # upstream.
    postPatch = postPatch + ''
      substituteInPlace src/offline/jerk_limited.cpp --replace-fail \
        "  size_t iter = 0;" \
        "  [[maybe_unused]] size_t iter = 0;"
    '';
  });

  turtlebot3-panorama = rosSuper.turtlebot3-panorama.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/ROBOTIS-GIT/turtlebot3_applications/pull/79
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail "COMPONENTS system" ""
    '';
  });

  turtlesim = rosSuper.turtlesim.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    dontWrapQtApps = false;
    nativeBuildInputs = nativeBuildInputs ++ [ self.qt5.wrapQtAppsHook ];
    postFixup = ''
        wrapQtApp "$out/lib/turtlesim/turtlesim_node"
      '';
  });

  ublox-gps = rosSuper.ublox-gps.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix for asio 1.36, ref https://github.com/KumarRobotics/ublox/pull/273
      (self.fetchpatch2 {
        url = "https://github.com/nim65s/ublox/commit/da37a9628db91aaafbcbe8b247c28c0d5863159f.patch?full_index=1";
        hash = "sha256-S1h+tw9juDe10I/oITnTYkGFtybI7sMEO7BftKhHo1I=";
        stripLen = 1;
      })
    ];
  });

  udp-driver = rosSuper.udp-driver.overrideAttrs ({
    patches ? [], ...
  }: {
    # fix for asio 1.36: https://github.com/ros-drivers/transport_drivers/pull/114
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/nim65s/transport_drivers/commit/6a5a003a07850afda9681843978f1c5f46d04000.patch?full_index=1";
        hash = "sha256-rOBbfYxqdrA0hQsl+dFKhyuEsLNXHIF1fj54sSf0FQY=";
        stripLen = 1;
      })
    ];
  });

  urdfdom = rosSuper.urdfdom.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix CMake relative install dir assumptions
      # https://github.com/ros/urdfdom/pull/142
      (self.fetchpatch2 {
        url = "https://github.com/ros/urdfdom/commit/61a7e35cd5abece97259e76aed8504052b2f5b53.patch?full_index=1";
        hash = "sha256-VaAjqVAytynFy03qpHfTvqPPcI3jKmd2HGoAQp2CBYQ=";
      })
    ];
  });

  urdfdom-headers = rosSuper.urdfdom-headers.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix CMake relative install dir assumptions
      # https://github.com/ros/urdfdom_headers/pull/66
      (self.fetchpatch2 {
        url = "https://github.com/ros/urdfdom_headers/commit/fa89f2d4744839827f41579004537c966a097681.patch?full_index=1";
        hash = "sha256-rwAlK2aeu4YYZ6B3K14l4FOt1A90vkblIv1k0zPtaSY=";
      })
    ];
  });

  usb-cam = rosSuper.usb-cam.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Remove undocumented pix_fmt (AV_PIX_FMT_XVMC) breaking the build
      (self.fetchpatch2 {
        url = "https://github.com/ros-drivers/usb_cam/commit/1d1970b1a88fb1be3b961073748879900d2b1a70.patch?full_index=1";
        hash = "sha256-W1ihgS2dHQT1SN2GyVkUdiId82ys6A1a2hwuk26ZXXk=";
      })
      # Remove avcodec_close() removed in FFmpeg 8.0 (avcodec_free_context suffices)
      (self.fetchpatch2 {
        url = "https://github.com/ros-drivers/usb_cam/commit/41805f7eb50f31e16839bb302df1bb5c6f30cb50.patch?full_index=1";
        hash = "sha256-JVoZgReNfYsh30qMFbIM25AALyq1KTdEGh63u1/B2e4=";
      })
      # Fix "anonymous non-C-compatible type given name for linkage purposes" with gcc16
      (self.fetchpatch2 {
        url = "https://github.com/ros-drivers/usb_cam/commit/c68f69ee30f325f8f5cca797dd02278f6f86a52f.patch?full_index=1";
        hash = "sha256-WTMfJe2Do4+a6xgTsTf2RRLWTm4pmp5Gd5Rt23sQblU=";
        # Other files conflict with 0.8.1, image_t is named in postPatch
        includes = [ "include/usb_cam/formats/*" ];
      })
    ];
    # Rest of the above upstream commit (same change as for other structs there)
    postPatch = postPatch + ''
      substituteInPlace include/usb_cam/usb_cam.hpp \
        --replace-fail $'typedef struct\n{\n  char * data;' $'typedef struct image_t\n{\n  char * data;'
    '';
  });

  web-video-server = rosSuper.web-video-server.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/RobotWebTools/web_video_server/pull/200
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail "REQUIRED COMPONENTS system" "REQUIRED" \
        --replace-fail "Boost::system" ""
    '';
  });

  webots-ros2-driver = rosSuper.webots-ros2-driver.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail 'find_package(Python 3.12 EXACT' 'find_package(Python 3.12'
    '';
  });

  zenoh-cpp-vendor = rosSuper.zenoh-cpp-vendor.overrideAttrs ({
    propagatedBuildInputs ? [], cmakeFlags ? [], ...
  }: {
    propagatedBuildInputs = propagatedBuildInputs ++ [
      self.zenoh-c
      self.zenoh-cpp
    ];
    cmakeFlags = cmakeFlags ++ [
      (lib.cmakeBool "USE_SYSTEM_ZENOH" true)
    ];
  });

  zmqpp-vendor = lib.patchAmentVendorGit rosSuper.zmqpp-vendor {
    patchesFor.zmqpp_vendor = [ ../humble/zmqpp-vendor/cmake-version.patch ];
  };
}
