
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-chaplus-ros";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/chaplus_ros/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "28961b7a36feaeb7a998db46f3870fa8b3ca621c63851c948ce25f35f190dc68";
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
