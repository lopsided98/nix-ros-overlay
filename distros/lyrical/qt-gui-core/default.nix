
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, qt-dotgraph, qt-gui, qt-gui-app, qt-gui-cpp, qt-gui-py-common }:
buildRosPackage {
  pname = "ros-lyrical-qt-gui-core";
  version = "2.11.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/qt_gui_core-release/archive/release/lyrical/qt_gui_core/2.11.3-1.tar.gz";
    name = "2.11.3-1.tar.gz";
    sha256 = "3e963938f34453a64a60e0df2e72f3d30a08b3167ac8ad08828009ce5bbc5cc2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ qt-dotgraph qt-gui qt-gui-app qt-gui-cpp qt-gui-py-common ];

  meta = {
    description = "Integration of the ROS package system and ROS-specific plugins for a Qt-based GUI.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
