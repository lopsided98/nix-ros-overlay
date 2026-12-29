# Top level package set
self:
# Distro package set
rosSelf: rosSuper: let
  inherit (rosSelf) lib;
in with lib; {
  as2-platform-dji-psdk = rosSuper.as2-platform-dji-psdk.overrideAttrs ({
    meta ? {}, ...
  }: {
    # package.xml has a typo in the license name ("BDS-3" instead of
    # "BSD-3") Fixed in https://github.com/aerostack2/as2_platform_dji_psdk/pull/7,
    # but not release to ROS.
    meta = meta // {
      license = map (l: if l == "BDS-3" then lib.licenses.bsd3 else l) meta.license;
    };
  });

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

  autoware-perception-rviz-plugin = rosSuper.autoware-perception-rviz-plugin.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Define the tinyxml2::tinyxml2 imported target before autoware_package()
    # transitively pulls in tinyxml2_vendor. Its tinyxml2_vendor-extras.cmake
    # otherwise tries to reconstruct the target from the empty TINYXML2_LIBRARY
    # variable (tinyxml-2 in nixpkgs ships a CMake config providing the target
    # instead) and aborts with "Unable to extract the library file path".
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "autoware_package()" \
        "find_package(tinyxml2 REQUIRED)
      autoware_package()"
    '';
    # Fix false-positive "error: array subscript ... is partly outside
    # array bounds" in lanelet2_io/io_handlers/Serialize.h with gcc16
    env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
  });

  autoware-planning-rviz-plugin = rosSuper.autoware-planning-rviz-plugin.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # - find PCL first to fix "visualization is required but vtk was not
    #   found" from PCLConfig.cmake when wrong order
    # - find tinyxml2 first to fix "Unable to extract the library file path"
    #   from tinyxml2_vendor (see autoware-perception-rviz-plugin)
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "find_package(autoware_cmake REQUIRED)" \
        "find_package(PCL REQUIRED)
      find_package(tinyxml2 REQUIRED)
      find_package(autoware_cmake REQUIRED)"
    '';
    # Fix false-positive "error: array subscript ... is partly outside
    # array bounds" in lanelet2_io/io_handlers/Serialize.h with gcc16
    env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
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

  autoware-utils-debug = rosSuper.autoware-utils-debug.overrideAttrs({
    cmakeFlags ? [], ...
  }: {
    cmakeFlags = cmakeFlags ++ [ "-DCMAKE_CXX_FLAGS=-Wno-error=array-bounds" ];
  });

  behaviortree-cpp-v3 = rosSuper.behaviortree-cpp-v3.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Fix ...gtest-1.17.0-dev/include/gtest/internal/gtest-port.h:273:2: error: #error C++ versions less than C++17 are not supported.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail 'set(CMAKE_CXX_STANDARD 14)' 'set(CMAKE_CXX_STANDARD 17)'
    '';
  });

  boost-plugin-loader = rosSuper.boost-plugin-loader.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # In Boost >= 1.88, boost::dll::import_symbol returns
    # std::shared_ptr instead of boost::shared_ptr. Use auto to stay
    # compatible with both. Upstream handles this in
    # https://github.com/tesseract-robotics/boost_plugin_loader/pull/29,
    # but it cannot be easily applied to old humble version.
    postPatch = postPatch + ''
      substituteInPlace include/boost_plugin_loader/plugin_loader.hpp \
        --replace-fail \
          'boost::shared_ptr<ClassBase> plugin = boost::dll::import_symbol<ClassBase>(lib, symbol_name);' \
          'auto plugin = boost::dll::import_symbol<ClassBase>(lib, symbol_name);'
    '';
  });

  camera-ros = rosSuper.camera-ros.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  canopen-core = rosSuper.canopen-core.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # https://github.com/ros-industrial/ros2_canopen/pull/399
    postPatch = ''
      substituteInPlace ConfigExtras.cmake --replace-fail \
        "find_package(Boost REQUIRED system thread)" \
        "find_package(Boost REQUIRED thread)"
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

  dwb-critics = rosSuper.dwb-critics.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
  });

  dwb-plugins = rosSuper.dwb-plugins.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
  });

  dynamic-edt-3d = rosSuper.dynamic-edt-3d.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "CMAKE_MINIMUM_REQUIRED(VERSION 3.0.2)" \
        "CMAKE_MINIMUM_REQUIRED(VERSION 3.5)"
    '';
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

  elite-robots-msgs = rosSuper.elite-robots-msgs.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    # https://github.com/EliteRobots/Elite_Robots_CS_ROS2_Driver/pull/1
    buildInputs = buildInputs ++ [ rosSelf.geometry-msgs ];
  });

  fastrtps = rosSuper.fastrtps.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      ./fastrtps/0001-Replace-io_service-with-io_context-to-be-compatible-.patch
      ./fastrtps/0002-Add-missing-include-cstdint.patch
      ./fastrtps/0003-asio-make_address-fix.patch
      ./fastrtps/0004-Fix-asio-compatibility-with-newer-asio-versions.patch
      ./fastrtps/0005-Fix-asio-strand-post-compatibility-in-TCPChannelReso.patch
      ./fastrtps/0006-Fix-resolver.resolve-brace-init-compat-in-TCPChannel.patch
      ./fastrtps/0007-Fix-IPLocator-resolveNameDNS-for-newer-asio-resolver.patch
      ./fastrtps/0008-Fix-remaining-io_service-usage-in-TLS-transport.patch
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

  fusioncore-ros = rosSuper.fusioncore-ros.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    # Nixpkgs contains newer proj than Ubuntu and it requires sqlite
    buildInputs = buildInputs ++ [ self.sqlite ];
  });

  gazebo-ros = rosSuper.gazebo-ros.overrideAttrs ({
    propagatedBuildInputs ? [ ], ...
  }: {
    propagatedBuildInputs = propagatedBuildInputs ++ [ self.qt5.qtbase ];
  });

  google-benchmark-vendor = lib.patchExternalProjectGit rosSuper.google-benchmark-vendor {
    url = "https://github.com/google/benchmark.git";
    rev = "c05843a9f622db08ad59804c190f98879b76beba";
    fetchgitArgs.hash = "sha256-h/e2vJacUp7PITez9HPzGc5+ofz7Oplso44VibECmsI=";
  };

  grid-map-cv = rosSuper.grid-map-cv.overrideAttrs ({
    ...
  }: {
    env.NIX_CFLAGS_COMPILE = toString [
      # Needed with GCC 12
      "-Wno-error=stringop-overflow"
      "-Wno-error=uninitialized"
      # Needed for GCC 13
      "-Wno-error=array-bounds"
    ];
  });

  grid-map-filters = rosSuper.grid-map-filters.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [self.pkg-config];
  });

  gtest-vendor = rosSuper.gtest-vendor.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Fix errors like:
    # "...ros-humble-gtest-vendor-1.10.9006-r1/src/gtest_vendor/./src/gtest-death-test.cc:1385:26: error: 'uintptr_t' does not name a type"
    # in packages cloudini-lib and pose-cov-ops.
    postPatch = postPatch + ''
      substituteInPlace src/gtest-death-test.cc --replace-fail \
        "#include <utility>" \
        "#include <cstdint>
        #include <utility>"
    '';
  });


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

  hey5-description = rosSuper.hey5-description.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.4.0)" \
        "cmake_minimum_required(VERSION 3.5)"
    '';
  });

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
    (patchVendorUrl rosSuper.int2dds-ffi-vendor {
      #revVariable = "INT2DDS_FFI_VERSION";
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

  lely-core-libraries = let
    fix-pkg-resources = self.fetchpatch2 {
      url = "https://gitlab.com/lely_industries/lely-core/-/merge_requests/150.patch";
      hash = "sha256-YDmLYVnwsxYtLOCaOy3LuqBNTo63LZ3bb2vStxN3yO0=";
    };
  in (lib.patchExternalProjectGit rosSuper.lely-core-libraries {
    url = "https://gitlab.com/lely_industries/lely-core.git";
    rev = "fb735b79cab5f0cdda45bc5087414d405ef8f3ab";
    fetchgitArgs = {
      hash = "sha256-TpEWho+lbhXGaZ24+86eVJttrxH2Kc9gZVOGWeR0LBE=";
      leaveDotGit = true;
    };
  }).overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Upstream builds with -Werror (hardcoded in configure.ac), which
    # fails with gcc16: "variable 'n' set but not used" in
    # src/io2/can_net.c. Not fixed upstream.
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=unused-but-set-variable" ];
    # ref. https://gitlab.com/lely_industries/lely-core/-/merge_requests/143
    # ref. https://gitlab.com/lely_industries/lely-core/-/merge_requests/150
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "CONFIGURE_COMMAND autoreconf -i <SOURCE_DIR>" \
        "PATCH_COMMAND sed -i \"s|ATOMIC_VAR_INIT(0)|0|\" include/lely/util/spscring.h
        && sed -i \"s|static const char tab.64. =|static const char tab[] =|\" src/util/print.c
        COMMAND git apply --whitespace=fix --reject ${fix-pkg-resources}
        CONFIGURE_COMMAND autoreconf -i <SOURCE_DIR>"
    '';
  });

  libcamera = rosSuper.libcamera.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Fix build with Python 3.12
      (self.fetchpatch2 {
        url = "https://github.com/openembedded/meta-openembedded/raw/7d8115d5507bac6c018fbff8a7aa9bc513c2bc46/meta-multimedia/recipes-multimedia/libcamera/libcamera/0001-mojom-Drop-using-imp-module.patch?full_index=1";
        hash = "sha256-EJqS8x17XI/s250G+H2Qz2sUEuSH9gKxYkFRoKV20iY=";
      })
    ];
    postPatch = postPatch + ''
      substituteInPlace include/libcamera/base/file.h --replace-fail \
        "#include <map>" \
        "#include <cstdint>
         #include <map>"
      substituteInPlace include/libcamera/internal/yaml_parser.h --replace-fail \
        "#include <iterator>" \
        "#include <cstdint>
         #include <iterator>"
      substituteInPlace src/libcamera/media_device.cpp --replace-fail \
        "lockf(fd_.get(), F_ULOCK, 0);" \
        "std::ignore = lockf(fd_.get(), F_ULOCK, 0);"
    '';
  });

  libfranka = rosSuper.libfranka.overrideAttrs ({
    cmakeFlags ? [], postPatch ? "", ...
  }: {
    # Don't require building from git repo. This is needed only for
    # creation of .deb package.
    postPatch = ''
      substituteInPlace CMakeLists.txt \
        --replace-fail 'set_version_from_git(PACKAGE_VERSION PACKAGE_TAG)' ""
      substituteInPlace common/CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.0.2)" \
        "cmake_minimum_required(VERSION 3.5.0)"
    '';
    # Uses custom flag to disable tests. Attempts to download GTest without
    # this.
    cmakeFlags = cmakeFlags ++ [ "-DBUILD_TESTS=OFF" ];
  });

  libnabo = rosSuper.libnabo.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 2.6)" \
        "cmake_minimum_required(VERSION 3.5)"
    '';
  });

  libphidget22 = patchVendorUrl rosSuper.libphidget22 {
    url = "https://www.phidgets.com/downloads/phidget22/libraries/linux/libphidget22/libphidget22-1.19.20240304.tar.gz";
    hash = "sha256-GpzGMpQ02s/X/XEcGoozzMjigrbqvAu81bcb7QG+36E=";
  };

  librealsense2 = (pipe rosSuper.librealsense2 [
    (pkg: patchExternalProjectGit pkg {
      file = "CMake/external_libcurl.cmake";
      originalUrl = ''"https://github.com/curl/curl.git"'';
      url = "https://github.com/curl/curl.git";
      originalRev = ''"curl-8_8_0"'';
      rev = "curl-8_8_0";
      fetchgitArgs.hash = "sha256-MjB6k8mDJypyuh6BN2hxy2My7/DfImjw+5iI729snBg=";
    })
    (pkg: patchVendorUrl pkg {
      file = "CMake/external_sqlite3.cmake";
      url = "https://sqlite.org/2025/sqlite-amalgamation-3490100.zip";
      hash = "sha256-bOvR2EA/xYww6Tk5skbz5uWNB2WlzVBUbxbAD9gF0sM=";
    })
    (pkg: patchExternalProjectGit pkg {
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

  libyaml-vendor = patchExternalProjectGit rosSuper.libyaml-vendor {
    url = "https://github.com/yaml/libyaml.git";
    rev = "2c891fc7a770e8ba2fec34fc6b545c672beb37e6";
    fetchgitArgs = {
      hash = "sha256-bqJPibk65os0nEywPVq9BP4t9GIQAMUOLRjHshDy58U=";
      postFetch = ''
        substituteInPlace $out/CMakeLists.txt \
          --replace-fail 'cmake_minimum_required(VERSION 3.0)' \
                         'cmake_minimum_required(VERSION 3.5)'
      '';
    };
  };

  lsc-ros2-driver = rosSuper.lsc-ros2-driver.overrideAttrs ({
    patches ? [], ...
  }: {
    # https://github.com/AutonicsLiDAR/lsc_ros2_driver/pull/3
    patches = patches ++ [(self.fetchpatch2 {
      url = "https://github.com/nim65s/lsc_ros2_driver/commit/6c2c5cf64fea0099358e610a7fff40db7c0922be.patch?full_index=1";
      hash = "sha256-sCgXA4aZ6mTJmkTv41c8PjwsaiDC1/tlwyZJ6Cg5kEo=";
    })];
  });

  mapviz = rosSuper.mapviz.overrideAttrs ({
    propagatedNativeBuildInputs ? [], ...
  }: {
    # Fixes build failure in mapviz_plugins
    # https://github.com/swri-robotics/mapviz/pull/905
    propagatedNativeBuildInputs = propagatedNativeBuildInputs ++ [ self.pkg-config ];
  });

  mcap-vendor = (patchExternalProjectGit (patchVendorUrl rosSuper.mcap-vendor {
    url = "https://github.com/foxglove/mcap/archive/refs/tags/releases/cpp/v0.8.0.tar.gz";
    sha256 = "sha256-KDP3I0QwjqWGOfOzY6DPF2aVgK56tDX0PzsQTP9u9Ug=";
  }) {
    url = "https://github.com/lz4/lz4.git";
    rev = "d44371841a2f1728a3f36839fd4b7e872d0927d3";
    fetchgitArgs.hash = "sha256-f7GZgOzUrkAfw1mqwlIKQQqDvkvIahGlHvq6AL+aAvA=";
  }).overrideAttrs ( {
    postPatch ? "", ...
  }: {
    # ref. https://github.com/foxglove/mcap/pull/1371
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "URL_HASH SHA1=b44637791da2c9c1cec61a3ba6994f1ef63a228c # v0.8.0" \
        "URL_HASH SHA1=b44637791da2c9c1cec61a3ba6994f1ef63a228c # v0.8.0
        PATCH_COMMAND sed -i \"1i #include <cstdint>\" cpp/mcap/include/mcap/types.hpp"
    '';
  });

  mecanum-drive-controller = rosSuper.mecanum-drive-controller.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    # See also https://github.com/ros-controls/ros2_controllers/pull/1941
    buildInputs = buildInputs ++ [ rosSelf.backward-ros ];
  });

  mimick-vendor = (patchExternalProjectGit rosSuper.mimick-vendor {
    url = "https://github.com/ros2/Mimick.git";
    rev = "de11f8377eb95f932a03707b583bf3d4ce5bd3e7";
    revVariable = "mimick_version";
    fetchgitArgs.hash = "sha256-adCxIl0F3QkgSimOhvuTyhmig1rFy/K9wxZ/+YCuxYo=";
  }).overrideAttrs ({
    postPatch ? "", ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=cpp" ];
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "UPDATE_COMMAND \"\"" \
        "UPDATE_COMMAND \"\"
         PATCH_COMMAND sed -i \"s|cmake_minimum_required (VERSION 2.8.12)|cmake_minimum_required (VERSION 3.5)|\" CMakeLists.txt"
    '';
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
    # https://github.com/moveit/moveit2/pull/3727
    postPatch = postPatch + ''
      substituteInPlace ConfigExtras.cmake \
        --replace-fail "  system" ""
    '';
  });

  moveit-kinematics = rosSuper.moveit-kinematics.overrideAttrs ({
    postPatch ? "", propagatedBuildInputs ? [], ...
  }: {
    # Added upstream in 2.7.2
    # https://github.com/ros-planning/moveit2/pull/2109
    propagatedBuildInputs = propagatedBuildInputs ++ [ rosSelf.moveit-ros-planning ];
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

  moveit-task-constructor-capabilities = rosSuper.moveit-task-constructor-capabilities.overrideAttrs ({
    patches ? [], ...
  }: {
    # ref. https://github.com/moveit/moveit_task_constructor/pull/712
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/moveit/moveit_task_constructor/commit/ed99e6b8656867cbdfd52ca4e9e85c743e59edf1.patch?full_index=1";
        hash = "sha256-Iz2nkUzhrNxJCJfObgm90OZXnvR8R0xHmKhsAoiElQw=";
        stripLen = 1;
      })
    ];
  });

  moveit-task-constructor-core = rosSuper.moveit-task-constructor-core.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Add missing #include <boost/core/demangle.hpp>
      (self.fetchpatch2 {
        url = "https://github.com/moveit/moveit_task_constructor/commit/b8b53cf1d9f8168defa863b034199e2629c0bfdc.patch?full_index=1";
        hash = "sha256-diIqBBDVDSjg2P62ClPY0/SuQWnq2B2uZJK1yiin6bU=";
        stripLen = 1;
      })
    ];
    # ref. https://github.com/moveit/moveit_task_constructor/pull/756
    postPatch = postPatch + ''
      substituteInPlace include/moveit/task_constructor/stage_p.h \
        --replace-fail "<fmt/core.h>" "<fmt/format.h>"
    '';
  });

  moveit-task-constructor-visualization= rosSuper.moveit-task-constructor-visualization.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # ref. https://github.com/moveit/moveit_task_constructor/pull/756
    postPatch = postPatch + ''
      substituteInPlace visualization_tools/src/display_solution.cpp \
        --replace-fail "<fmt/core.h>" "<fmt/format.h>"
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
    # fix FindTBB used in autoware-map-height-fitter
    # ref. https://github.com/KIT-MRT/mrt_cmake_modules/pull/40
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/KIT-MRT/mrt_cmake_modules/commit/e0b17b017affcf715514c9895008dfff654c2873.patch?full_index=1";
        hash = "sha256-zy6TVF5P4r+g8kqbF53oqotom0Avpztp67whZ4DzF00=";
      })
      (self.fetchpatch2 {
        url = "https://github.com/KIT-MRT/mrt_cmake_modules/commit/56bb3808fd7883c1afb216bb9b974fb4d6f16ed0.patch?full_index=1";
        hash = "sha256-6BclHo/NEXPSnjjZ1TNF1cPdDCy3t4tjSP5oAgDQS50=";
      })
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
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds"];
  });

  nav2-behaviors = rosSuper.nav2-behaviors.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" "-Wno-error=maybe-uninitialized" ];
  });

  nav2-costmap-2d = rosSuper.nav2-costmap-2d.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds"];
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
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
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

  nav2-planner = rosSuper.nav2-planner.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
  });

  nav2-smoother = rosSuper.nav2-smoother.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
  });

  nav2-waypoint-follower = rosSuper.nav2-waypoint-follower.overrideAttrs({
    ...
  }: {
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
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

  novatel-oem7-driver = (patchExternalProjectGit rosSuper.novatel-oem7-driver {
    url = "https://github.com/novatel/novatel_edie";
    rev = "d02ccc2dfe531d642c1e2ca8a8c0f8205c856f23";
    fetchgitArgs.hash = "sha256-ZQ7z9vQ8quI+SoNhB93tTw5LQe07UAKdbJJpaMj1C6I=";
  }).overrideAttrs ({ ... }: {
    dontFixCmake = true;
  });

  octomap = rosSuper.octomap.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # fix errors with recent compilers and C++17/20 standard
      (self.fetchpatch2 {
        url = "https://github.com/OctoMap/octomap/commit/8178b4f28c72a8c7b84ece25bda7a59df8d14eb8.patch?full_index=1";
        hash = "sha256-BT6WeDyKntIkx2+Z4WfW//+MhDWLs+47kubeDvQ8BFI=";
        # cmdinclude/octomap/OcTreeBase.h:46:21: error: template-id not allowed for constructor in C++20 [-Werror=template-id-cdtor]
        includes = [ "include/octomap/OcTreeBase.h*" ];
        stripLen = 1;
      })
      # Fix ScanGraph.h c++20 compilation error
      (self.fetchpatch2 {
        url = "https://github.com/OctoMap/octomap/commit/5a54ff4ab82534da9ca0eb9a16afdb53eb7cfcc5.patch?full_index=1";
        hash = "sha256-LtI47iqQSgyZTEqxUfxVGwUjWM6BylMFwWKGTmq22Ag=";
        stripLen = 1;
      })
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
      substituteInPlace CMakeLists.txt \
        --replace-fail 'CMAKE_MINIMUM_REQUIRED(VERSION 3.0.2)' \
                       'CMAKE_MINIMUM_REQUIRED(VERSION 3.5)'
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

  osqp-vendor = pipe rosSuper.osqp-vendor [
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

    (pkg: patchExternalProjectGit pkg {
      url = "https://github.com/osqp/osqp.git";
      rev = "v0.6.2";
      revVariable = "git_tag";
      fetchgitArgs.hash = "sha256-RYk3zuZrJXPcF27eMhdoZAio4DZ+I+nFaUEg1g/aLNk=";
    })
  ];

  pal-gazebo-worlds = rosSuper.pal-gazebo-worlds.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.4.0)" \
        "cmake_minimum_required(VERSION 3.5.0)"
    '';
  });

  pangolin = rosSuper.pangolin.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace components/pango_python/pybind11/CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.4)" \
        "cmake_minimum_required(VERSION 3.5)"
    '';
  });

  parameter-traits = rosSuper.parameter-traits.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # Needed to build autoware-path-generator-1.7.0-r2
    postPatch = postPatch + ''
      substituteInPlace include/parameter_traits/parameter_traits.hpp \
        --replace-fail 'tl_expected/expected.hpp' 'tl/expected.hpp'
    '';
  });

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

  play-motion2 = rosSuper.play-motion2.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # ref. https://github.com/ros2/rclcpp/pull/3211
    postPatch = postPatch + ''
      sed -i "1i #include <functional>" src/utils/motion_loader.*
    '';
  });

  plotjuggler = rosSuper.plotjuggler.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  plotjuggler-ros = rosSuper.plotjuggler-ros.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    # TODO: Remove after https://github.com/PlotJuggler/plotjuggler-ros-plugins/pull/107
    # appears in a release
    nativeBuildInputs = nativeBuildInputs ++ [ rosSelf.ros-environment ];
  });

  popf = rosSuper.popf.override {
    # Fix "libfl.so.2: undefined reference to `yylex'"
    flex = self.flex_2_5_35;
  };

  pybind11-json-vendor = (patchExternalProjectGit rosSuper.pybind11-json-vendor {
    url = "https://github.com/pybind/pybind11_json.git";
    originalRev = "\${pybind11_json_version}";
    rev = "0fbbe3bbb27bd07a5ec7d71cbb1f17eaf4d37702";
    fetchgitArgs.hash = "sha256-GQldzT1YU6I1s1RFfzNIJNaIY/LsrsTevoaUoz1SK+Y=";
  }).overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        'UPDATE_COMMAND ""' 'UPDATE_COMMAND ""'$'\n'"PATCH_COMMAND sed -i -e \"s|cmake_minimum_required(VERSION 3.4.3)|cmake_minimum_required(VERSION 3.10)|\" CMakeLists.txt"
    '';
  });

  python-qt-binding = rosSuper.python-qt-binding.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/ros-visualization/python_qt_binding/commit/e78372fd63eda527c9fad5fcdab8ca31eb3f36d2.patch?full_index=1";
        hash = "sha256-8injdFw4qKue+8JvT1kCrZHfxFYudXYlcQccVpropXM=";
      })
      (self.fetchpatch2 {
        url = "https://github.com/ros-visualization/python_qt_binding/commit/ee4d43bcdb0c5c5d40f81dea3de6185298ab34a7.patch?full_index=1";
        hash = "sha256-LgzWQ4Kvn25OAgaSIvCobLRzqCNzuDT/mZAXjyoXqTE=";
      })
    ];
  });

  qml6-ros2-plugin = rosSuper.qml6-ros2-plugin.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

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

  rmf-task = rosSuper.rmf-task.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # fix for GCC 15, ref. https://github.com/open-rmf/rmf_task/pull/133
      (self.fetchpatch2 {
        url = "https://github.com/nim65s/rmf_task/commit/8aaacbe009022540cce1cd3ff3282413cf08a42c.patch?full_index=1";
        hash = "sha256-xpn2yWMRyXUPTf0OdCjGGkKcNLHO6jAnWz4NeXInI2I=";
        stripLen = 1;
      })
    ];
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

  rmf-traffic-ros2 = rosSuper.rmf-traffic-ros2.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  robotiq-grippers-sdk-vendor = lib.patchAmentVendorGit rosSuper.robotiq-grippers-sdk-vendor {};

  robotont-driver = rosSuper.robotont-driver.overrideAttrs ({
    postPatch ? "",
    patches ? [], ...
  }: {
    patches = patches ++ [
      # fix for asio 1.36, ref. https://github.com/robotont/robotont_driver/pull/22
      (self.fetchpatch2 {
        url = "https://github.com/nim65s/robotont_driver/commit/16910c7d40c5300829d0dc113189f8a0312e8638.patch?full_index=1";
        hash = "sha256-J53fq0E3dJadXqPhQoGarquwSCISW0AQLLvxlrTigTI=";
      })
    ];
  });

  ros2-medkit-linux-introspection = rosSuper.ros2-medkit-linux-introspection.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  ros2-ouster = rosSuper.ros2-ouster.overrideAttrs ({
    buildInputs ? [], ...
  }: {
    buildInputs = buildInputs ++ [ self.jsoncpp self.libpcap ];
  });

  rosgraph-monitor = rosSuper.rosgraph-monitor.overrideAttrs ({
    patches ? [], ...
  }: {
    # https://github.com/ros-tooling/graph-monitor/pull/51
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/ros-tooling/graph-monitor/commit/c01089650d008fbe140e90ba14bfd3d5c143b24b.patch?full_index=1";
        hash = "sha256-UJ8k/3Y+FqjQg4rR8Dt0Q8+JsMQN9Hyht1mob5N3m4M=";
        stripLen = 1;
      })
    ];
  });

  rosidl-generator-py = rosSuper.rosidl-generator-py.overrideAttrs ({
    postPatch ? "", ...
  }: let
    python3 = rosSelf.python3;
  in {
    # Fix finding NumPy headers
    postPatch = postPatch + ''
      substituteInPlace cmake/rosidl_generator_py_generate_interfaces.cmake \
       --replace-fail '"import numpy"' "" \
       --replace-fail 'numpy.get_include()' "'${python3.pkgs.numpy}/${python3.sitePackages}/numpy/_core/include'"
    '';
  });

  rot-conv = rosSuper.rot-conv.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.3)" \
        "cmake_minimum_required(VERSION 3.5)"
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

  rviz-ogre-vendor = (patchVendorUrl rosSuper.rviz-ogre-vendor {
    url = "https://github.com/OGRECave/ogre/archive/v1.12.1.zip";
    sha256 = "1iv6k0dwdzg5nnzw2mcgcl663q4f7p2kj7nhs8afnsikrzxxgsi4";
  }).overrideAttrs ({ postPatch ? "", ... }: {
    # Prevent replacing $out/opt/.. with $out/var/empty/..
    dontFixCmake = true;
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail 'PATCH_COMMAND' 'PATCH_COMMAND'$'\n'"sed -i -e \"s|cmake_minimum_required(VERSION 3.3.0)|cmake_minimum_required(VERSION 3.5.0)|\" CMakeLists.txt &&"
    '';
  });

  shared-queues-vendor = patchVendorUrl (patchVendorUrl rosSuper.shared-queues-vendor {
    url = "https://github.com/cameron314/concurrentqueue/archive/8f65a8734d77c3cc00d74c0532efca872931d3ce.zip";
    sha256 = "0cmsmgc87ndd9hiv187xkvjkn8fipn3hsijjc864h2lfcyigbxq1";
  }) {
    url = "https://github.com/cameron314/readerwriterqueue/archive/ef7dfbf553288064347d51b8ac335f1ca489032a.zip";
    sha256 = "1255n51y1bjry97n4w60mgz6b9h14flfrxb01ihjf6pwvvfns8ag";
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
    postPatch ? "", patches ? [], meta ? {}, ...
  }: {
    # https://github.com/SteveMacenski/slam_toolbox/pull/854
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt lib/karto_sdk/CMakeLists.txt \
        --replace-fail " system" ""
    '';
    # ceres-solver >=2.2 dropped ceres::LocalParameterization in favor of ceres::Manifold;
    # https://github.com/SteveMacenski/slam_toolbox/pull/687
    patches = patches ++ [
      (self.fetchpatch2 {
        url = "https://github.com/SteveMacenski/slam_toolbox/commit/8749e3392f80e400409da00a9e7fc401ba0818d5.patch?full_index=1";
        hash = "sha256-5trmJZZWBXQhwo8bHnMKCfToET5WMXdiNaXGgpInE9Q=";
      })
    ];
    # package.xml only says "LGPL", without specifying the version
    # https://github.com/SteveMacenski/slam_toolbox/pull/899
    meta = meta // {
      license = map (l: if l == "LGPL" then lib.licenses.lgpl21Only else l) meta.license;
    };
  });

  spatio-temporal-voxel-layer = rosSuper.spatio-temporal-voxel-layer.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # boost removed in https://github.com/SteveMacenski/spatio_temporal_voxel_layer/pull/356
    # but that does not apply cleanly
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail "COMPONENTS system thread" "COMPONENTS thread"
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
        url = "https://github.com/ros/urdfdom/commit/cbe6884d267779463bb444be851f6404e692cc0a.patch?full_index=1";
        hash = "sha256-K1SaI7L2tajqxBthrhXjEknMJyNG7erspu5WGewXRGI=";
      })
      # fix: missing header
      (self.fetchpatch2 {
        url = "https://github.com/ros/urdfdom/commit/4768260074a90510571810d7439113960a304d44.patch?full_index=1";
        hash = "sha256-K13ALfH5OwvOX6qplRBe4IqfF4RrgukIYqb+UT7GCLU=";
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
        url = "https://github.com/ros/urdfdom_headers/commit/c9c993147bbf18d5ec83bae684c5780281e529b4.patch?full_index=1";
        hash = "sha256-12jJEf+YKO25HbMdUmBbGi+CNkYxY0b7QXroWps24BA=";
      })
      # Update cmake_minimum_required
      (self.fetchpatch2 {
        url = "https://github.com/ros/urdfdom_headers/commit/aedc2f08310e74d00c5eadefd07461fa52890fbb.patch?full_index=1";
        hash = "sha256-6pShWs+FiZUwbNRC5Tys73mlW2FoPMd4D9pCN75unJc=";
      })
    ];
  });

  usb-cam = rosSuper.usb-cam.overrideAttrs ({
    nativeBuildInputs ? [],
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Remove undocumented pix_fmt (AV_PIX_FMT_XVMC) breaking the build
      (self.fetchpatch2 {
        url = "https://github.com/ros-drivers/usb_cam/commit/1d1970b1a88fb1be3b961073748879900d2b1a70.patch?full_index=1";
        hash = "sha256-W1ihgS2dHQT1SN2GyVkUdiId82ys6A1a2hwuk26ZXXk=";
      })
      # fix for newer ffmpeg, ref https://github.com/ros-drivers/usb_cam/pull/342, merged upstream
      (self.fetchpatch2 {
        url = "https://github.com/ros-drivers/usb_cam/commit/9c7e4dad36f7ddc20c207aa2e4d1512a5188a60a.patch?full_index=1";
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

    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  vrpn = rosSuper.vrpn.overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # Fix compatibility with recent CMake versions
      (self.fetchpatch2 {
        url = "https://github.com/vrpn/vrpn/commit/04d86b71de06cb6cb8d2cb7276fef27275d083d2.patch?full_index=1";
        hash = "sha256-DgXKd6w1+2t4GC918YbkBpecnFeGRmMyuAzegLXZee4=";
      })
    ];
    postPatch = postPatch + ''
      substituteInPlace quat/CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 2.6)" \
        "cmake_minimum_required(VERSION 3.5)"
      substituteInPlace cmake/FindOpenHaptics.cmake --replace-fail \
        "cmake_minimum_required(VERSION 2.6.3)" \
        "cmake_minimum_required(VERSION 3.5)"
      substituteInPlace client_src/CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 2.6)" \
        "cmake_minimum_required(VERSION 3.5)"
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
        --replace-fail 'find_package(Python 3.10 EXACT' 'find_package(Python 3.10'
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
    patchesFor.zmqpp_vendor = [ ./zmqpp-vendor/cmake-version.patch ];
  };
}
