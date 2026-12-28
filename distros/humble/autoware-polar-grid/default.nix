
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, autoware-cmake, autoware-lint-common, pluginlib, qt5, rclcpp, rviz-common, rviz-ogre-vendor }:
buildRosPackage {
  pname = "ros-humble-autoware-polar-grid";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/humble/autoware_polar_grid/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "ddbcdefdf823182efb27bb322535c1a62cc07cef90755b13124c1ca25166ec29";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto autoware-cmake ];
  checkInputs = [ ament-lint-auto autoware-lint-common ];
  propagatedBuildInputs = [ pluginlib qt5.qtbase rclcpp rviz-common rviz-ogre-vendor ];
  nativeBuildInputs = [ ament-cmake-auto autoware-cmake ];
  passthru.rosExecDepends = [ pluginlib rclcpp rviz-common rviz-ogre-vendor ];

  meta = {
    description = "The autoware_polar_grid package";
    license = with lib.licenses; [ asl20 ];
  };
}
