
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, autoware-cmake, autoware-lint-common, pluginlib, qt5, rclcpp, rviz-common }:
buildRosPackage {
  pname = "ros-humble-tier4-datetime-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/humble/tier4_datetime_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "e6f482689b7da4d8eac62824e5d310ae837df4e5f84e445daa02b415c2965e06";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto autoware-cmake ];
  checkInputs = [ ament-lint-auto autoware-lint-common ];
  propagatedBuildInputs = [ pluginlib qt5.qtbase rclcpp rviz-common ];
  nativeBuildInputs = [ ament-cmake-auto autoware-cmake ];
  passthru.rosExecDepends = [ pluginlib rclcpp rviz-common ];

  meta = {
    description = "The tier4_datetime_rviz_plugin package";
    license = with lib.licenses; [ asl20 ];
  };
}
