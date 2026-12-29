
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, eigen, moveit-core, pluginlib, rclcpp, tf2-eigen }:
buildRosPackage {
  pname = "ros-rolling-crx-kinematics";
  version = "1.1.0-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/crx_kinematics-release/archive/release/rolling/crx_kinematics/1.1.0-3.tar.gz";
    name = "1.1.0-3.tar.gz";
    sha256 = "fa6f767b80c34cdb99732a0ce4de963d83a1b952115a090cc07d200688a3d690";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ eigen moveit-core pluginlib rclcpp tf2-eigen ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ moveit-core pluginlib rclcpp tf2-eigen ];

  meta = {
    description = "C++ implementation of FK/IK for Fanuc CRX series cobots";
    license = with lib.licenses; [ mit ];
  };
}
