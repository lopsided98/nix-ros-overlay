
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-cmake-gtest, ament-index-cpp, ament-lint-auto, autoware-adapi-v1-msgs, autoware-cmake, autoware-geography-utils, autoware-lanelet2-extension, autoware-lint-common, autoware-map-msgs, boost, geometry-msgs, lanelet2-core, lanelet2-io, pluginlib, qt5, rclcpp, rviz-2d-overlay-msgs, rviz-2d-overlay-plugins, rviz-common, rviz-ogre-vendor, rviz-rendering }:
buildRosPackage {
  pname = "ros-humble-autoware-minimap-overlay-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/humble/autoware_minimap_overlay_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "17ead7d9e7356e1bb55c65651fce621496e43df24252fe1897f659973b25d8ab";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto autoware-cmake boost qt5.qtbase ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto autoware-lint-common ];
  propagatedBuildInputs = [ ament-index-cpp autoware-adapi-v1-msgs autoware-geography-utils autoware-lanelet2-extension autoware-map-msgs geometry-msgs lanelet2-core lanelet2-io pluginlib qt5.qtsvg rclcpp rviz-2d-overlay-msgs rviz-2d-overlay-plugins rviz-common rviz-ogre-vendor rviz-rendering ];
  nativeBuildInputs = [ ament-cmake-auto autoware-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp autoware-adapi-v1-msgs autoware-geography-utils autoware-lanelet2-extension autoware-map-msgs geometry-msgs lanelet2-core lanelet2-io pluginlib rclcpp rviz-2d-overlay-msgs rviz-2d-overlay-plugins rviz-common rviz-ogre-vendor rviz-rendering ];

  meta = {
    description = "RViz overlay that shows a map around the vehicle, with the goal pose and the route to it.";
    license = with lib.licenses; [ asl20 ];
  };
}
