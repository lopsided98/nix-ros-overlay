
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-cmake-ros, ament-lint-auto, ament-lint-common, launch-ros, launch-testing, launch-testing-ament-cmake, python3Packages, rclpy, rmw-fastrtps-cpp, torch-conversions-py }:
buildRosPackage {
  pname = "ros-lyrical-torch-conversions-py-cpu";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/torch_conversions_py_cpu/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "1c71aa973af9987eb7f64aef458fc5cc29d002feee9af457124e3f1ac846e6d4";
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
