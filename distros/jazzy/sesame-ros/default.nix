
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-jazzy-sesame-ros";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/sesame_ros/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "937cdf7efa266d665ca2159919bf36adaa124041f57c24760b377f262e1e0896";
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
