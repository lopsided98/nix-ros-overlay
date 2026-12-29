
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-copyright, ament-cmake-cppcheck, ament-cmake-cpplint, ament-cmake-flake8, ament-cmake-gtest, ament-cmake-pep257, ament-cmake-pytest, ament-cmake-python, ament-cmake-ros, ament-cmake-uncrustify, ament-copyright, ament-flake8, ament-pep257, geometry-msgs, pluginlib, python3Packages, rclcpp, rclcpp-action, rclpy, rosidl-default-generators, rosidl-runtime-py, tf2, vda5050-msgs }:
buildRosPackage {
  pname = "ros-humble-vda5050-connector";
  version = "2.0.2-r1";

  src = fetchurl {
    url = "https://github.com/inorbit-ai/ros_amr_interop-release/archive/release/humble/vda5050_connector/2.0.2-1.tar.gz";
    name = "2.0.2-1.tar.gz";
    sha256 = "a44546d708d7d618099fe9270a232647ae924212f55378e17c4409f0c39739ab";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ament-cmake-ros rosidl-default-generators ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-copyright ament-cmake-cppcheck ament-cmake-cpplint ament-cmake-flake8 ament-cmake-gtest ament-cmake-pep257 ament-cmake-pytest ament-cmake-uncrustify ament-copyright ament-flake8 ament-pep257 python3Packages.pytest python3Packages.pytest-mock ];
  propagatedBuildInputs = [ geometry-msgs pluginlib python3Packages.paho-mqtt rclcpp rclcpp-action rclpy rosidl-runtime-py tf2 vda5050-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ament-cmake-ros rosidl-default-generators ];
  passthru.rosExecDepends = [ geometry-msgs pluginlib rclcpp rclcpp-action rclpy rosidl-runtime-py tf2 vda5050-msgs ];

  meta = {
    description = "ROS2 to VDA5050 / VDA5050 to ROS2 connector";
    license = with lib.licenses; [ bsd3 asl20 ];
  };
}
