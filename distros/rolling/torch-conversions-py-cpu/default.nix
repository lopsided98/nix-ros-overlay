
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-cmake-ros, ament-lint-auto, ament-lint-common, launch-ros, launch-testing, launch-testing-ament-cmake, python3Packages, rclpy, rmw-fastrtps-cpp, torch-conversions-py }:
buildRosPackage {
  pname = "ros-rolling-torch-conversions-py-cpu";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/torch_conversions_py_cpu/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "68b9efdd48ff35ec9034001b85b1fdd6b3daacd414b74523e960616a46b1593a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ament-cmake-ros ament-lint-auto ament-lint-common launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rclpy rmw-fastrtps-cpp ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ torch-conversions-py ];

  meta = {
    description = "CPU conversion plugin for Python Torch tensor messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
