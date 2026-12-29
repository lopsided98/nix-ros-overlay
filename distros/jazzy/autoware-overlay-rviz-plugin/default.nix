
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-index-cpp, ament-lint-auto, autoware-internal-planning-msgs, autoware-lint-common, autoware-perception-msgs, autoware-vehicle-msgs, boost, rviz-2d-overlay-msgs, rviz-2d-overlay-plugins, rviz-common, rviz-ogre-vendor, rviz-rendering }:
buildRosPackage {
  pname = "ros-jazzy-autoware-overlay-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/jazzy/autoware_overlay_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "4e2cae1812a2b0bcea0c9b878777c41b824091da191677826d36e27dc841d4a6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto autoware-lint-common ];
  propagatedBuildInputs = [ ament-index-cpp autoware-internal-planning-msgs autoware-perception-msgs autoware-vehicle-msgs boost rviz-2d-overlay-msgs rviz-2d-overlay-plugins rviz-common rviz-ogre-vendor rviz-rendering ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ ament-index-cpp autoware-internal-planning-msgs autoware-perception-msgs autoware-vehicle-msgs rviz-2d-overlay-msgs rviz-2d-overlay-plugins rviz-common rviz-ogre-vendor rviz-rendering ];

  meta = {
    description = "RViz2 plugin for 2D overlays in the 3D view for Autoware.";
    license = with lib.licenses; [ asl20 ];
  };
}
