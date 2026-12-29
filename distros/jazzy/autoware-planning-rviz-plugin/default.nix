
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, autoware-cmake, autoware-internal-planning-msgs, autoware-lanelet2-extension, autoware-lint-common, autoware-map-msgs, autoware-planning-msgs, autoware-utils, autoware-vehicle-info-utils, boost, qt5, rclcpp, rviz-2d-overlay-msgs, rviz-2d-overlay-plugins, rviz-common, rviz-default-plugins, rviz-rendering, tf2-geometry-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-jazzy-autoware-planning-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/jazzy/autoware_planning_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "2c565c12473aee9f5194a2a9bd883bad660930733ce53b54f82d6aea09b9e419";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake autoware-cmake ];
  checkInputs = [ ament-lint-auto autoware-lint-common ];
  propagatedBuildInputs = [ autoware-internal-planning-msgs autoware-lanelet2-extension autoware-map-msgs autoware-planning-msgs autoware-utils autoware-vehicle-info-utils boost qt5.qtbase rclcpp rviz-2d-overlay-msgs rviz-2d-overlay-plugins rviz-common rviz-default-plugins rviz-rendering tf2-geometry-msgs tf2-ros visualization-msgs ];
  nativeBuildInputs = [ ament-cmake autoware-cmake ];
  passthru.rosExecDepends = [ autoware-internal-planning-msgs autoware-lanelet2-extension autoware-map-msgs autoware-planning-msgs autoware-utils autoware-vehicle-info-utils rclcpp rviz-2d-overlay-msgs rviz-2d-overlay-plugins rviz-common rviz-default-plugins rviz-rendering tf2-geometry-msgs tf2-ros visualization-msgs ];

  meta = {
    description = "The autoware_planning_rviz_plugin package";
    license = with lib.licenses; [ asl20 ];
  };
}
