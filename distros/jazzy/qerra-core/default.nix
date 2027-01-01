
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, geometry-msgs, launch, launch-ros, nav-msgs, python3Packages, rclpy, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-qerra-core";
  version = "2.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/qerra_core-release/archive/release/jazzy/qerra_core/2.7.0-1.tar.gz";
    name = "2.7.0-1.tar.gz";
    sha256 = "b615667dcf0c76719063f355da29225e03919b348537f5a4c30e3e8dee8d7200";
  };

  buildType = "ament_python";
  checkInputs = [ python3Packages.pytest ];
  propagatedBuildInputs = [ geometry-msgs launch launch-ros nav-msgs rclpy sensor-msgs std-msgs ];

  meta = {
    description = "QERRA-v2 Classical: Supervisory Gate (Layer 1A) and Human-State Reflex (Layer 1B) ROS 2 safety wrapper";
    license = with lib.licenses; [ asl20 ];
  };
}
