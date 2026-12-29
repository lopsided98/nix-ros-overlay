
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, autoware-cmake, autoware-lanelet2-extension, autoware-lint-common, autoware-map-msgs, autoware-perception-msgs, boost, pluginlib, qt5, rviz-common, rviz-default-plugins, rviz2, tf2-geometry-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-humble-autoware-perception-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/humble/autoware_perception_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "25c7195a4c2ac617e274cd5c195c029e50b978affff5b1b8626cf3f7d7b03cbf";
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
