
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-lyrical-sesame-ros";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/sesame_ros/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "6ce2e42c5f703fe81fd2a48cf4cf9ab548dc668833d7dc28094ba425381f6886";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  propagatedBuildInputs = [ python3Packages.requests ];
  nativeBuildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ jsk-ros1-ros2-compat rclpy rosidl-default-runtime ];

  meta = {
    description = "ROS API for Sesame smart lock";
    license = with lib.licenses; [ bsd3 ];
  };
}
