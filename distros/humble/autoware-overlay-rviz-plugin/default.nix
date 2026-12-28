
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-index-cpp, ament-lint-auto, autoware-internal-planning-msgs, autoware-lint-common, autoware-perception-msgs, autoware-vehicle-msgs, boost, rviz-2d-overlay-msgs, rviz-2d-overlay-plugins, rviz-common, rviz-ogre-vendor, rviz-rendering }:
buildRosPackage {
  pname = "ros-humble-autoware-overlay-rviz-plugin";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_rviz_plugins-release/archive/release/humble/autoware_overlay_rviz_plugin/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "a9fe53cac1c1fd1cc26ec135996b9d7778ba92cde9c4cdad4536875a861e78a7";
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
