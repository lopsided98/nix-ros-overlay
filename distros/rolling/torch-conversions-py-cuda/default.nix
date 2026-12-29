
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-cmake-ros, ament-lint-auto, ament-lint-common, cuda-buffer-py, launch-ros, launch-testing, launch-testing-ament-cmake, python3-torch-cuda-vendor, python3Packages, rclpy, rmw-fastrtps-cpp, torch-conversions-py }:
buildRosPackage {
  pname = "ros-rolling-torch-conversions-py-cuda";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/torch_conversions_py_cuda/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "49095c2252986ae2f53acc005cf29835e70192c67a74a153d2487f60e6f35f10";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ament-cmake-ros ament-lint-auto ament-lint-common launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rclpy rmw-fastrtps-cpp ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ cuda-buffer-py python3-torch-cuda-vendor torch-conversions-py ];

  meta = {
    description = "CUDA conversion plugin for Python Torch tensor messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
