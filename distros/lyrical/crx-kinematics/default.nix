
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, eigen, moveit-core, pluginlib, rclcpp, tf2-eigen }:
buildRosPackage {
  pname = "ros-lyrical-crx-kinematics";
  version = "1.1.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/crx_kinematics-release/archive/release/lyrical/crx_kinematics/1.1.0-2.tar.gz";
    name = "1.1.0-2.tar.gz";
    sha256 = "54d81c5e1ecde5c03c74e0f66b822356f041841f99dfbd51219ae8e9af8dc2ef";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ eigen moveit-core pluginlib rclcpp tf2-eigen ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "C++ implementation of FK/IK for Fanuc CRX series cobots";
    license = with lib.licenses; [ mit ];
  };
}
