
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_dynamixel_hardware_interface, gz-ros2-control, open-manipulator-description, rclpy, robot-state-publisher, ros-gz-bridge, ros-gz-image, ros-gz-sim, ros2-control, ros2-controllers, rviz2, xacro }:
buildRosPackage {
  pname = "ros-lyrical-open-manipulator-bringup";
  version = "4.1.2-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/open_manipulator-release/archive/release/lyrical/open_manipulator_bringup/4.1.2-3.tar.gz";
    name = "4.1.2-3.tar.gz";
    sha256 = "982a0a13cb6bcc69c2ed2813769db357502a1c1dd44015fcce0a4ec552f922d3";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ _unresolved_dynamixel_hardware_interface rclpy ros-gz-bridge ros-gz-image ros-gz-sim ];
  passthru.rosExecDepends = [ gz-ros2-control open-manipulator-description rclpy robot-state-publisher ros-gz-bridge ros-gz-image ros-gz-sim ros2-control ros2-controllers rviz2 xacro ];

  meta = {
    description = "OpenMANIPULATOR bringup ROS 2 package.";
    license = with lib.licenses; [ asl20 ];
  };
}
