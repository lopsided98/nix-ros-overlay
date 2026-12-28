
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-python, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, binutils, python3, python3-torch-vendor, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-python3-torch-cuda-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/python3_torch_cuda_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "933ce4c304029c77ced6c34070932ee5c39e1675a7caa5d734eb7829f5313c1c";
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
