
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, geometry-msgs, rclpy }:
buildRosPackage {
  pname = "ros-jazzy-turtlebot3-teleop";
  version = "2.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/turtlebot3-release/archive/release/jazzy/turtlebot3_teleop/2.4.1-1.tar.gz";
    name = "2.4.1-1.tar.gz";
    sha256 = "4f50cd020a467a117c2cfbb7ad3b6f07b351211b8c7bf5856d66633ec487291c";
  };

  buildType = "ament_python";
  passthru.rosExecDepends = [ geometry-msgs rclpy ];

  meta = {
    description = "Teleoperation node using keyboard for TurtleBot3.";
    license = with lib.licenses; [ asl20 ];
  };
}
