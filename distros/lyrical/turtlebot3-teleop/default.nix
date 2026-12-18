
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, geometry-msgs, rclpy }:
buildRosPackage {
  pname = "ros-lyrical-turtlebot3-teleop";
  version = "2.4.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/turtlebot3-release/archive/release/lyrical/turtlebot3_teleop/2.4.0-1.tar.gz";
    name = "2.4.0-1.tar.gz";
    sha256 = "3fd5bcc5f2a1f49ac13e747a12d5e2d7cb2085d61213fdd791eaf1ccc2ac2453";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ geometry-msgs rclpy ];

  meta = {
    description = "Teleoperation node using keyboard for TurtleBot3.";
    license = with lib.licenses; [ asl20 ];
  };
}
