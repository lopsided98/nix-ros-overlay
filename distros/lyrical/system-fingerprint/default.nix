
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3Packages, rcl-interfaces, rclpy, ros2action, ros2cli, ros2node, ros2param, ros2topic }:
buildRosPackage {
  pname = "ros-lyrical-system-fingerprint";
  version = "0.7.0-r5";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros_system_fingerprint-release/archive/release/lyrical/system_fingerprint/0.7.0-5.tar.gz";
    name = "0.7.0-5.tar.gz";
    sha256 = "15fe11fc6d4ee6bd23e00ebb6b84d39fb073d6a0b7e17fa1e1a954e8e89d8461";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.gitpython rcl-interfaces rclpy ros2action ros2cli ros2node ros2param ros2topic ];
  passthru.rosExecDepends = [ rcl-interfaces rclpy ros2action ros2cli ros2node ros2param ros2topic ];

  meta = {
    description = "The system_fingerprint package";
    license = with lib.licenses; [ bsd2 ];
  };
}
