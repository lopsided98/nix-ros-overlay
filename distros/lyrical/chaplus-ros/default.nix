
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-chaplus-ros";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/chaplus_ros/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "d1ed325219ab716d7bb717db07b7470b193ccf72a5f7ce44aa8f1f592890d02a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment ];
  propagatedBuildInputs = [ python3Packages.requests ];
  nativeBuildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment ];
  passthru.rosExecDepends = [ ament-index-python jsk-ros1-ros2-compat rclpy std-msgs ];

  meta = {
    description = "The ROS package for chaplus service";
    license = with lib.licenses; [ bsd3 ];
  };
}
