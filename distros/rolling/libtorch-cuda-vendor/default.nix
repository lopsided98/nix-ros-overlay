
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-vendor-package, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, binutils, libtorch-vendor, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-libtorch-cuda-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/libtorch_cuda_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "cf3371c53879dd2ee88e235e99159fb6fa5e3d7322b05c1383df6b83482293b8";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-vendor-package binutils python3Packages.pip ];
  checkInputs = [ ament-cmake-xmllint ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit libtorch-vendor ];
  nativeBuildInputs = [ ament-cmake ament-cmake-vendor-package ];
  passthru.rosExecDepends = [ libtorch-vendor ];

  meta = {
    description = "CUDA LibTorch 2.14.0 distribution for C++ Torch conversions.";
    license = with lib.licenses; [ asl20 ];
  };
}
