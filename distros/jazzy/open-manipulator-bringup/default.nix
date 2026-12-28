
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, dynamixel-hardware-interface, gz-ros2-control, open-manipulator-description, rclpy, robot-state-publisher, ros-gz-bridge, ros-gz-image, ros-gz-sim, ros2-control, ros2-controllers, rviz2, xacro }:
buildRosPackage {
  pname = "ros-jazzy-open-manipulator-bringup";
  version = "4.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/open_manipulator-release/archive/release/jazzy/open_manipulator_bringup/4.1.3-1.tar.gz";
    name = "4.1.3-1.tar.gz";
    sha256 = "4bacf8071d457d54dc110e47bffc37f6cad8b9957ac239ff645e937776f7f90c";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ dynamixel-hardware-interface rclpy ros-gz-bridge ros-gz-image ros-gz-sim ];
  passthru.rosExecDepends = [ dynamixel-hardware-interface gz-ros2-control open-manipulator-description rclpy robot-state-publisher ros-gz-bridge ros-gz-image ros-gz-sim ros2-control ros2-controllers rviz2 xacro ];

  meta = {
    description = "OpenMANIPULATOR bringup ROS 2 package.";
    license = with lib.licenses; [ asl20 ];
  };
}
