
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-lint-auto, ament-lint-common, pkg-config, pluginlib, python-qt-binding, python3, qt-gui, qt6, tinyxml-2 }:
buildRosPackage {
  pname = "ros-rolling-qt-gui-cpp";
  version = "3.0.5-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/qt_gui_core-release/archive/release/rolling/qt_gui_cpp/3.0.5-1.tar.gz";
    name = "3.0.5-1.tar.gz";
    sha256 = "92bc0a97b1236645e4d816d633e74a3d34d3b9e5be97cc1405ea28da62453909";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake pkg-config python-qt-binding python3 ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ pluginlib qt-gui qt6.qtbase tinyxml-2 ];
  nativeBuildInputs = [ ament-cmake pkg-config ];

  meta = {
    description = "qt_gui_cpp provides the foundation for C++-bindings for qt_gui and creates bindings for every generator available.
    At least one specific binding must be available in order to use C++-plugins.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
