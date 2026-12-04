# Top level package set
self:
# Distro package set
rosSelf: rosSuper: let
  inherit (rosSelf) lib;
in {
  autoware-lanelet2-extension = rosSuper.autoware-lanelet2-extension.overrideAttrs ({
    ...
  }: {
    # Fix false-positive "error: array subscript ... is partly outside
    # array bounds" in lanelet2_io/io_handlers/Serialize.h with gcc16
    env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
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
    postPatch ? "", ...
  }: {
    # Fix "'SCHAR_MIN' was not declared in this scope" caused by missing
    # #include <climits>. Not fixed upstream yet.
    postPatch = postPatch + ''
      substituteInPlace include/cras_cpp_common/param_utils/param_convert.hpp \
        --replace-fail '#include <cfloat>' $'#include <cfloat>\n#include <climits>'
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

  fastdds = rosSuper.fastdds.overrideAttrs ({
    env ? {}, ...
  }: {
    # Upstream sets CMAKE_COMPILE_WARNING_AS_ERROR and GCC 16 reports
    # a (false positive) stringop-overflow in the bundled sqlite3.c
    # on aarch64.
    env = env // {
      NIX_CFLAGS_COMPILE = toString (env.NIX_CFLAGS_COMPILE or "") + " -Wno-error=stringop-overflow";
    };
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
      FOXGLOVE_SDK_VERSION = "0.30.2";
      systemToPlatform = {
        "x86_64-linux" = "x86_64-unknown-linux-gnu";
        "aarch64-linux" = "aarch64-unknown-linux-gnu";
        "x86_64-darwin" = "x86_64-apple-darwin";
        "aarch64-darwin" = "aarch64-apple-darwin";
      };
      systemToHash = {
        "x86_64-linux" = "sha256-cb+N7WkH8qu1KLeETZ1EHYK5PgZ5yIck/BFE5lZ74tk=";
        "aarch64-linux" = "sha256-njiLA3TvLDqhUrz9HX9KgQUoOr05y16krnRhm8/rf9c=";
        "x86_64-darwin" = "sha256-s6UhvcLSlZ3Bl1tvFrIUchYFRKu0gqkqdZcVPIbioUQ=";
        "aarch64-darwin" = "sha256-dEVNztrAD6uPHdUwj4ixAfh9Fb9n6Z5T3vjV3RHQWoE=";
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

  google-benchmark-vendor = lib.patchExternalProjectGit rosSuper.google-benchmark-vendor {
    url = "https://github.com/google/benchmark.git";
    rev = "344117638c8ff7e239044fd0fa7085839fc03021";
    fetchgitArgs.hash = "sha256-gztnxui9Fe/FTieMjdvfJjWHjkImtlsHn6fM1FruyME=";
  };

  gtsam = rosSuper.gtsam.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix "Rt... may be used uninitialized" in Gal3.cpp with gcc16
      (self.fetchpatch2 {
        name = "gcc16-buggy-too.patch";
        url = "https://github.com/borglab/gtsam/commit/c2dce6cb8525a67edc6ce0c0d68600b35d020695.patch?full_index=1";
        hash = "sha256-Nw5y6qofy9bTZxec2XLMsBtXwzMcii+Pf9obfFBqW50=";
      })
      # Fix "'<unknown>' may be used uninitialized" in ShonanAveraging with gcc16
      (self.fetchpatch2 {
        name = "more-gcc16-pragmas.patch";
        url = "https://github.com/borglab/gtsam/commit/b95dd8b3465349075df832ea41fe8b511bd485b5.patch?full_index=1";
        hash = "sha256-3VdCv2b9iWgBs3r1FzRPujjY9b1CGtM2Z///etTxWjU=";
        # Does not apply to 4.3.0
        excludes = [ "gtsam/geometry/SO4.cpp" ];
      })
    ];
  });

  gz-cmake-vendor = lib.patchAmentVendorGit rosSuper.gz-cmake-vendor { };

  gz-common-vendor = (lib.patchAmentVendorGit rosSuper.gz-common-vendor { }).overrideAttrs({
    buildInputs ? [], ...
  }: {
    buildInputs = buildInputs ++ [ self.zlib ];
  });

  gz-dartsim-vendor = lib.patchAmentVendorGit rosSuper.gz-dartsim-vendor {
    patchesFor.gz_dartsim_vendor = [
      # Fix "implicit capture of 'this' via '[=]' is deprecated in C++20"
      (self.fetchpatch2 {
        url = "https://github.com/dartsim/dart/commit/26506c6d530bb62cc5712056f714b57df0739b4a.patch?full_index=1";
        hash = "sha256-DspzG9HOauqVGRromCEoAmYCpFTAJiRx7m1kf0rH6HU=";
      })
    ];
  };

  gz-fuel-tools-vendor = lib.patchAmentVendorGit rosSuper.gz-fuel-tools-vendor { };

  gz-gui-vendor = lib.patchAmentVendorGit rosSuper.gz-gui-vendor { };

  gz-launch-vendor = lib.patchAmentVendorGit rosSuper.gz-launch-vendor { };

  gz-math-vendor = lib.patchAmentVendorGit rosSuper.gz-math-vendor { };

  gz-msgs-vendor = lib.patchAmentVendorGit rosSuper.gz-msgs-vendor { };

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

  gz-physics-vendor = lib.patchAmentVendorGit rosSuper.gz-physics-vendor { };

  gz-plugin-vendor = lib.patchAmentVendorGit rosSuper.gz-plugin-vendor { };

  gz-rendering-vendor = (lib.patchAmentVendorGit rosSuper.gz-rendering-vendor { }).overrideAttrs({
    nativeBuildInputs ? [],
    ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.pkg-config ];
  });

  gz-sensors-vendor = lib.patchAmentVendorGit rosSuper.gz-sensors-vendor { };

  gz-sim-vendor = lib.patchAmentVendorGit rosSuper.gz-sim-vendor { };

  gz-tools-vendor = (lib.patchAmentVendorGit rosSuper.gz-tools-vendor { }).overrideAttrs({
    nativeBuildInputs ? [],
    propagatedNativeBuildInputs ? [],
    qtWrapperArgs ? [],
    postFixup ? "", ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.qt6.wrapQtAppsHook ];
    propagatedNativeBuildInputs = propagatedNativeBuildInputs ++ [
      self.qt6.qtbase
      self.qt6.qtdeclarative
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

  gz-transport-vendor = (lib.patchAmentVendorGit rosSuper.gz-transport-vendor { }).overrideAttrs({
    buildInputs ? [], ...
  }: {
    buildInputs = buildInputs ++ [ self.libsodium ];
  });

  gz-utils-vendor = lib.patchAmentVendorGit rosSuper.gz-utils-vendor { };

  hardware-interface = rosSuper.hardware-interface.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = [
      # Fix build error with GCC 15 in joint_trajectory_controller
      # https://github.com/ros-controls/ros2_control/pull/3174
      (self.fetchpatch2 {
        url = "https://github.com/wentasah/ros2_control/commit/4f8c27fc8b7e8ff855258318fe3e301f3ac52f99.patch?full_index=1";
        hash = "sha256-l+ouh9M2ZlPjLT5Q3xrLtPpTGAAcfS2AR0VCsOs2V4o=";
        stripLen = 1;
      })
    ];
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

  # upstream archived
  kinematics-interface-pinocchio = null;

  lanelet2-core = rosSuper.lanelet2-core.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix compilation with Boost 1.87
      (self.fetchpatch2 {
        url = "https://github.com/fzi-forschungszentrum-informatik/Lanelet2/pull/399/commits/ab7d2f4dee299563c6313336c070ed99635aba3f.patch?full_index=1";
        hash = "sha256-aFpKnQwd0FmyaDK2mHi5bWri8nKTWbgAt/PF7EpuYmE=";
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
    url = "https://github.com/foxglove/mcap/archive/refs/tags/releases/cpp/v2.1.3.tar.gz";
    hash = "sha256-GBp8UsyYJETN71Mwh7MhU4sCX8xe7CWOBInWi5zlPe0=";
  };

  mimick-vendor = (lib.patchAmentVendorGit rosSuper.mimick-vendor { }).overrideAttrs({ ... }: {
    # Remove once https://github.com/Snaipe/Mimick/commit/321fcc74c1828e73af72cd75460857e1a3a549b9
    # propagates to a ROS release
    NIX_CFLAGS_COMPILE = toString [ "-Wno-error=cpp" ];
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

  mp-units-vendor = lib.patchAmentVendorGit rosSuper.mp-units-vendor {};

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

  multisensor-calibration = (rosSuper.multisensor-calibration.override { qt5 = self.qt6; }).overrideAttrs ({
    patches ? [], postPatch ? "", ...
  }: {
    patches = patches ++ [
      # fix: detect Qt6 build of rviz_common
      (self.fetchpatch2 {
        url = "https://github.com/FraunhoferIOSB/multisensor_calibration/commit/af24ebc1ebd558aa991f5e771c286362591879e5.patch?full_index=1";
        hash = "sha256-0fHOBVe2bwmNzUe4Ix8XC/7aS+NqspvH9Ju3u4GfXXs=";
        stripLen = 1;
      })
    ];
    # pcl::ConvexHull is instantiated in the package (PCL_NO_PRECOMPILE)
    # so it calls qhull directly, but qhull is not linked.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt \
        --replace-fail "    pcl_visualization" "    pcl_visualization QHULL::QHULL"
    '';
  });

  nav2-mppi-controller = rosSuper.nav2-mppi-controller.overrideAttrs({
    CXXFLAGS ? "", ...
  }: {
    CXXFLAGS = "${CXXFLAGS} -Wno-error=null-dereference";
  });

  nav2-navfn-planner = rosSuper.nav2-navfn-planner.overrideAttrs({
    postPatch ? "", ...
  }: {
    # Fix "variable 'k' set but not used [-Werror=unused-but-set-variable]"
    # with gcc16. Not fixed upstream.
    postPatch = postPatch + ''
      substituteInPlace src/navfn.cpp \
        --replace-fail '      int k = i * nx;' '      [[maybe_unused]] int k = i * nx;'
    '';
  });

  nav2-smoother = rosSuper.nav2-smoother.overrideAttrs({
    CXXFLAGS ? "", ...
  }: {
    CXXFLAGS = "${CXXFLAGS} -Wno-error=null-dereference";
  });

  nav2-util = rosSuper.nav2-util.overrideAttrs({
    propagatedBuildInputs ? [], ...
  }: {
    # https://github.com/ros-navigation/navigation2/pull/6323
    propagatedBuildInputs = propagatedBuildInputs ++ [ rosSelf.angles ];
  });

  nlohmann-json-schema-validator-vendor = (lib.patchExternalProjectGit rosSuper.nlohmann-json-schema-validator-vendor {
    url = "https://github.com/pboettch/json-schema-validator.git";
    rev = "c780404a84dd9ba978ba26bc58d17cb43fa7bc80";
    revVariable = "nlohmann_json_schema_validator_version";
    fetchgitArgs.hash = "sha256-VTRnlkcSPMCRQiu5H2P44nHG1JMV9gl04xYjppstsk4=";
  }).overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "CMAKE_ARGS" \
        "COMMAND sed -i \"s|cmake_minimum_required(VERSION 3.2)|cmake_minimum_required(VERSION 3.10)|\" CMakeLists.txt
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

  nonpersistent-voxel-layer = rosSuper.nonpersistent-voxel-layer.overrideAttrs ({
    postPatch ? "", ...
  }: {
    # nav2_costmap_2d headers use std::atomic<std::shared_ptr>, which
    # requires C++20 ("std::atomic requires a trivially copyable type").
    # Upstream still forces C++17.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail '-std=c++17' '-std=c++20'
    '';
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
      # osqp v1.0.0 fetches qdldl from GitHub via CMake FetchContent as part
      # of its own configure step, which fails in the sandboxed build.
      # Redirect it to a pre-fetched source instead.
      postPatch = postPatch + ''
        substituteInPlace CMakeLists.txt --replace-fail \
          "set(extra_cmake_args)" \
          "set(extra_cmake_args -DFETCHCONTENT_SOURCE_DIR_QDLDL=${self.fetchgit {
            url = "https://github.com/osqp/qdldl.git";
            rev = "v0.1.8";
            hash = "sha256-qCeOs4UjZLuqlbiLgp6BMxvw4niduCPDOOqFt05zi2E=";
          }})"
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
      rev = "v1.0.0";
      revVariable = "git_tag";
      fetchgitArgs.hash = "sha256-BOAytzJzHcggncQzeDrXwJOq8B3doWERJ6CKIVg1yJY=";
    })
  ];

  # Make the PCL derivation compatible with the rtabmap package. The
  # nixpkgs rtabmap derivation (see below) builds against PCL with
  # Qt6-enabled VTK (pcl.override { vtk = vtkWithQt6; }). As a result,
  # its exported rtabmap::core target references the VTK::GUISupportQt
  # target. Downstream packages that call find_package(RTABMap) must
  # use the same PCL configuration; otherwise, the VTK::GUISupportQt
  # target will be undefined, causing CMake to fail. To ensure all ROS
  # packages resolve the PCL dependency consistently to a single
  # version, override the PCL package from nixpkgs with a different
  # version (see ../../pkgs/default.nix). For older ROS distributions,
  # a similar override is used, but with Qt5 instead of Qt6.
  pcl = self.pclWithQt6;

  pcl-conversions = rosSuper.pcl-conversions.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix compile errors in pcl-ros caused by rosidl_buffer introduction
      # https://github.com/ros-perception/perception_pcl/pull/529
      (self.fetchpatch2 {
        url = "https://github.com/ros-perception/perception_pcl/commit/bb5cc41a2491138005bb0f733b0f0e26b8055c50.patch?full_index=1";
        hash = "sha256-fCooAtkdesigd0jggYA7TYmc7LsK0rTL9eLAKAVVDOY=";
        stripLen = 1;
      })
    ];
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

  # Build against Qt6. Upstream builds against qt5, but in Nix, we get
  # a Qt version conflict.
  plansys2-tools = rosSuper.plansys2-tools.override { qt5 = self.qt6; };

  plotjuggler-ros = rosSuper.plotjuggler-ros.overrideAttrs ({
    version, ...
  }: {
    src = assert lib.assertMsg (version == "2.3.1-r3") "Unexpected plotjuggler-ros version. Remove or update the override!";
      # fix: detect rclcpp API differences via RCLCPP_VERSION_GTE (#115)
      self.fetchFromGitHub {
        owner = "PlotJuggler";
        repo = "plotjuggler-ros-plugins";
        rev = "9cb0b596bc94bde4fa4e9f3a462dcbe78d5a2377";
        sha256 = "sha256-KC61MW1pVYeLsSW7o2M/2Z5FKRblfhVPwtmesN6jsBk";
      };
  });

  popf = rosSuper.popf.override {
    # Fix "libfl.so.2: undefined reference to `yylex'"
    flex = self.flex_2_5_35;
  };

  pybind11-json-vendor = lib.patchAmentVendorGit rosSuper.pybind11-json-vendor { };

  # This meta-package is referenced by the rosdep key python3-qt-bindings,
  # which is used by packages such as rqt. These packages depend on Qt5 in
  # older ROS distributions and Qt6 in Lyrical and newer releases.
  #
  # On Ubuntu (and similar distributions), python3-qt-bindings
  # resolves to different system packages depending on the OS version.
  # In Nix, however, we do not use different nixpkgs versions for
  # different ROS distros. Instead, we define the rosdep key to always
  # resolve to python-qt-bindings-deps, and we define this package
  # differently for each ROS distribution to depend on the appropriate
  # Qt version.
  python-qt-bindings-deps = self.stdenv.mkDerivation {
    name = "python-qt-bindings-deps";
    dontUnpack = true;
    dontBuild = true;
    dontInstall = true;
    propagatedBuildInputs = with rosSelf.python3Packages; [
      pyqt-builder
      pyqt6
      pyqt6-sip
      pyside6
      self.pkg-config
      self.qt6.qtbase
      self.qt6.qtdeclarative
      sip
    ];
    propagatedNativeBuildInputs = [ self.qt6.wrapQtAppsHook ];
  };

  rcutils = rosSuper.rcutils.overrideAttrs ({
    postPatch ? "", ...
  }: lib.optionalAttrs self.stdenv.hostPlatform.isDarwin {
    # Apple Clang rejects brace-init of an _Atomic scalar ("illegal
    # initializer type 'atomic_int_least64_t'").
    # https://github.com/ros2/rcutils/pull/586
    postPatch = postPatch + ''
      substituteInPlace src/testing/fault_injection.c --replace-fail \
        'atomic_int_least64_t g_rcutils_fault_injection_count = {-1};' \
        'atomic_int_least64_t g_rcutils_fault_injection_count = -1;'
    '';
  });

  rmf-reservation-msgs = rosSuper.rmf-reservation-msgs.overrideAttrs ({
    meta ? {}, ...
  }: {
    # package.xml only says "Apache", without specifying the version
    # https://github.com/open-rmf/rmf_internal_msgs/pull/99
    meta = meta // {
      license = map (l: if l == "Apache" then lib.licenses.asl20 else l) meta.license;
    };
  });

  rmf-task-sequence = rosSuper.rmf-task-sequence.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        nlohmann_json_schema_validator::validator nlohmann_json_schema_validator
    '';
  });

  roboplan-oink = rosSuper.roboplan-oink.overrideAttrs ({
    propagatedBuildInputs ? [], ...
  }: {
    # Prevent cmake from fetching osqp-eigen via git
    propagatedBuildInputs = propagatedBuildInputs ++ [ self.osqp-eigen ];
  });


  rosidlcpp-generator-core = rosSuper.rosidlcpp-generator-core.override { fmt = self.fmt_9; };
  rosidlcpp-generator-cpp = rosSuper.rosidlcpp-generator-cpp.override { fmt = self.fmt_9; };
  rosidlcpp-generator-py = rosSuper.rosidlcpp-generator-py.override { fmt = self.fmt_9; };
  rosidlcpp-generator-type-description = rosSuper.rosidlcpp-generator-type-description.override { fmt = self.fmt_9; };
  rosidlcpp-typesupport-fastrtps-c = rosSuper.rosidlcpp-typesupport-fastrtps-c.override { fmt = self.fmt_9; };
  rosidlcpp-typesupport-fastrtps-cpp = rosSuper.rosidlcpp-typesupport-fastrtps-cpp.override { fmt = self.fmt_9; };

  rqt-robot-monitor = rosSuper.rqt-robot-monitor.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.qt6.wrapQtAppsHook ];
  });

  # Use rtabmap derivation from nixpkgs, but with the source from ROS.
  rtabmap = self.rtabmap.overrideAttrs ({
    propagatedBuildInputs ? [], version, ...
  }: {
    inherit (rosSuper.rtabmap)
      pname
      version;
    src = rosSuper.rtabmap.src // { tag = lib.head (lib.split "-" version); };
    propagatedBuildInputs = propagatedBuildInputs ++ [
      self.librealsense
      self.octomap
      self.qt6.qtbase
      self.qt6.wrapQtAppsHook
    ];
  });

  rtabmap-rviz-plugins = rosSuper.rtabmap-rviz-plugins.override { qt5 = self.qt6; };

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
    '';
  };

  rviz-rendering = rosSuper.rviz-rendering.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace src/rviz_rendering/render_system.cpp \
        --replace-fail '/ "opt" / "rviz_ogre_vendor"' ""
    '';
  });

  # See also overrides in ros2-overlay.nix.
  rviz2 = rosSuper.rviz2.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    nativeBuildInputs = nativeBuildInputs ++ [ self.qt6.wrapQtAppsHook ];
  });

  sdformat-vendor = lib.patchAmentVendorGit rosSuper.sdformat-vendor { };

  shared-queues-vendor = lib.patchVendorUrl rosSuper.shared-queues-vendor {
    url = "https://github.com/cameron314/readerwriterqueue/archive/ef7dfbf553288064347d51b8ac335f1ca489032a.zip";
    hash = "sha256-TyFt3d78GidhDGD17KgjAaZl/qvAcGJP8lmu4EOxpYg=";
  };

  sick-safevisionary-base = rosSuper.sick-safevisionary-base.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail \
        "cmake_minimum_required(VERSION 3.0.2)" \
        "cmake_minimum_required(VERSION 3.10)"\
    '';
  });

  slam-toolbox = (rosSuper.slam-toolbox.override { qt5 = self.qt6; }).overrideAttrs ({
    meta ? {}, ...
  }: {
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
    # nav2_costmap_2d headers use std::atomic<std::shared_ptr>, which
    # requires C++20 ("std::atomic requires a trivially copyable type").
    # Upstream still forces C++17.
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt --replace-fail '-std=c++17' '-std=c++20'
    '';
  });

  turtlesim = rosSuper.turtlesim.overrideAttrs ({
    nativeBuildInputs ? [], ...
  }: {
    dontWrapQtApps = false;
    nativeBuildInputs = nativeBuildInputs ++ [ self.qt6.wrapQtAppsHook ];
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

  urdfdom = rosSuper.urdfdom.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix CMake relative install dir assumptions
      # https://github.com/ros/urdfdom/pull/224
      (self.fetchpatch2 {
        url = "https://github.com/ros/urdfdom/commit/229c3ae867ba770dcade50b3ee520d81ff3b0413.patch?full_index=1";
        hash = "sha256-yOkgsmFRVwkmV6XMKaiPkBUIqxhZ6kfGK5H+dieuMls=";
      })
    ];
  });

  urdfdom-headers = rosSuper.urdfdom-headers.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Fix CMake relative install dir assumptions
      # https://github.com/ros/urdfdom_headers/pull/90
      (self.fetchpatch2 {
        url = "https://github.com/ros/urdfdom_headers/commit/90efa6072dc239f78d37288a49f24d8aee1aaad2.patch?full_index=1";
        hash = "sha256-XFudlWVAcj2m7PwW/1KakDsG7ArVSijCio+xfVrbfb8=";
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

  velodyne-pointcloud = rosSuper.velodyne-pointcloud.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # chore: tf2_ros to hpp headers
      # https://github.com/ros-drivers/velodyne/pull/566
      (self.fetchpatch2 {
        url = "https://github.com/ros-drivers/velodyne/commit/674314aaec007027b760a3b023c463d82b6cc083.patch?full_index=1";
        hash = "sha256-Dd0iec7mYMmxaEqI46LAdVSfhrEV6SKMTA+R7sCdhd0=";
        relative = "velodyne_pointcloud";
      })
    ];
  });

  webots-ros2-driver = rosSuper.webots-ros2-driver.overrideAttrs ({
    postPatch ? "", ...
  }: {
    postPatch = postPatch + ''
      substituteInPlace CMakeLists.txt\
        --replace-fail 'find_package(Python 3.12 EXACT' 'find_package(Python 3.12'
    '';
  });

  yasmin-factory = rosSuper.yasmin-factory.overrideAttrs ({
    patches ? [], ...
  }: {
    patches = patches ++ [
      # Add missing include
      # https://github.com/uleroboticsgroup/yasmin/pull/92
      (self.fetchpatch2 {
        url = "https://github.com/wentasah/yasmin/commit/2445d87187c421b8eb3fc651e12cc28efaaf9867.patch?full_index=1";
        hash = "sha256-lJLzm2E/j2mXn4/3FAti6w7Abfk5pMUwtmc7qAkNf0Y=";
        stripLen = 1;
      })
    ];
  });

  zenoh-cpp-vendor = (lib.patchAmentVendorGit rosSuper.zenoh-cpp-vendor {
    # Patch the build.rs script to be able to build internal
    # opaque-types crate without network access.
    patchesFor.zenoh_c_vendor = [ ./zenoh-cpp-vendor/zenoh-c.patch ];
  }).overrideAttrs(finalAttrs: {
    nativeBuildInputs ? [], postPatch ? "", passthru ? {}, ...
  }: let
    outputHashes = {
      "zenoh-1.10.1" = "sha256-IqXHTGDYQ2kcfbYYD4g7bch7GabMZ8jjYZU/pLRE870=";
    };
    zenoh-c-source = finalAttrs.passthru.amentVendorSrcs.zenoh_c_vendor;
  in {
    postPatch = postPatch + ''
      ln -s ${zenoh-c-source}/Cargo.lock Cargo.lock
    '';
    nativeBuildInputs = nativeBuildInputs ++ [
      self.rustPlatform.cargoSetupHook
      self.rustc
    ];
    cargoDeps = self.rustPlatform.importCargoLock {
      lockFile = "${zenoh-c-source}/Cargo.lock";
      inherit outputHashes;
    };

    # Prepare vendored dependencies for internal opaque-types crate.
    # Execute in subshell to not change variables set by the normal
    # cargoSetupPostUnpackHook.
    preBuild = ''
      (
        mkdir nix-zenoh-opaque-types
        cd nix-zenoh-opaque-types
        cargoDeps=${self.rustPlatform.importCargoLock {
          lockFile = "${zenoh-c-source}/build-resources/opaque-types/Cargo.lock";
          inherit outputHashes;
        }}
        cargoSetupPostUnpackHook
      )
      # Export information for use by our patched build.rs script.
      export NIX_ZENOH_OPAQUE_TYPES_CARGO_CONFIG=$PWD/nix-zenoh-opaque-types/.cargo/config.toml
    '';
  });

  zmqpp-vendor = lib.patchExternalProjectGit rosSuper.zmqpp-vendor {
    url = "https://github.com/zeromq/zmqpp.git";
    originalRev = "master";
    rev = "da73a138f290274cfd604b3f05a908956390a66e";
    fetchgitArgs = {
      hash = "sha256-VwZcSoUS/Dhw+dMRDP/neNUTNEUBd0kxjK8qGv/WJRQ=";
      postFetch = ''
        substituteInPlace $out/CMakeLists.txt --replace-fail \
          "cmake_minimum_required(VERSION 2.8.12)" \
          "cmake_minimum_required(VERSION 3.5)"
      '';
    };
  };
}
