
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-python, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, binutils, python3, python3-torch-vendor, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-python3-torch-cuda-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/python3_torch_cuda_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "b4f8de8ac6c117af0f74626f9683e6a5c5d43c63f23f33429b17695ce5d45d04";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python binutils python3Packages.pip ];
  checkInputs = [ ament-cmake-xmllint ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit python3 python3-torch-vendor ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ python3-torch-vendor ];

  meta = {
    description = "Vendor package for the CUDA Python Torch distribution.";
    license = with lib.licenses; [ asl20 ];
  };
}
