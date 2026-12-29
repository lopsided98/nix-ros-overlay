
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, geometry-msgs, rclpy }:
buildRosPackage {
  pname = "ros-lyrical-turtlebot3-teleop";
  version = "2.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/turtlebot3-release/archive/release/lyrical/turtlebot3_teleop/2.4.1-1.tar.gz";
    name = "2.4.1-1.tar.gz";
    sha256 = "1b01e24f7a7c3e330420098c9f46c1484b5b9e94038e2929946c0d1e303eaf46";
  };

  buildType = "ament_python";
  passthru.rosExecDepends = [ geometry-msgs rclpy ];

  meta = {
    description = "Teleoperation node using keyboard for TurtleBot3.";
    license = with lib.licenses; [ asl20 ];
  };
}
