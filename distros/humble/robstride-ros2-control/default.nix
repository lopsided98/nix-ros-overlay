
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, hardware-interface, pluginlib, rclcpp, rclcpp-lifecycle, robstride-driver, xacro }:
buildRosPackage {
  pname = "ros-humble-robstride-ros2-control";
  version = "0.4.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robstride_ros2-release/archive/release/humble/robstride_ros2_control/0.4.0-1.tar.gz";
    name = "0.4.0-1.tar.gz";
    sha256 = "a5d2ce042383f69782609ec3e37838953a1b7aa1aaf973d4889c56c4ae331f81";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ hardware-interface pluginlib rclcpp rclcpp-lifecycle robstride-driver ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ hardware-interface pluginlib rclcpp rclcpp-lifecycle robstride-driver xacro ];

  meta = {
    description = "ros2_control SystemInterface for multi-axis RobStride private-CAN actuators.";
    license = with lib.licenses; [ mit ];
  };
}
