
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, eigen, moveit-core, pluginlib, rclcpp, tf2-eigen }:
buildRosPackage {
  pname = "ros-humble-crx-kinematics";
  version = "1.1.0-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/crx_kinematics-release/archive/release/humble/crx_kinematics/1.1.0-3.tar.gz";
    name = "1.1.0-3.tar.gz";
    sha256 = "97f21a41d6e225b50002ec1299a0e80975e442c7b8a83bb5205e83b421558dcb";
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
