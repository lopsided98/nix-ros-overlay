
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, autoware-cmake, autoware-lanelet2-extension, autoware-lint-common, autoware-map-msgs, autoware-perception-msgs, boost, pluginlib, qt5, rviz-common, rviz-default-plugins, rviz2, tf2-geometry-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-jazzy-autoware-perception-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/jazzy/autoware_perception_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "86c548290831bcbf02e19f4ed77bed4bb218bb22dae2d8f986249a049adbef51";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake autoware-cmake boost ];
  checkInputs = [ ament-lint-auto autoware-lint-common ];
  propagatedBuildInputs = [ autoware-lanelet2-extension autoware-map-msgs autoware-perception-msgs pluginlib qt5.qtbase rviz-common rviz-default-plugins tf2-geometry-msgs tf2-ros visualization-msgs ];
  nativeBuildInputs = [ ament-cmake autoware-cmake ];
  passthru.rosExecDepends = [ autoware-lanelet2-extension autoware-map-msgs autoware-perception-msgs pluginlib rviz-common rviz-default-plugins rviz2 tf2-geometry-msgs tf2-ros visualization-msgs ];

  meta = {
    description = "Contains plugins to visualize object detection outputs";
    license = with lib.licenses; [ asl20 cc-by-sa-40 ];
  };
}
