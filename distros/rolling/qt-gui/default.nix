
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, python-qt-binding, python3Packages, tango-icons-vendor }:
buildRosPackage {
  pname = "ros-rolling-qt-gui";
  version = "3.0.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/qt_gui_core-release/archive/release/rolling/qt_gui/3.0.6-1.tar.gz";
    name = "3.0.6-1.tar.gz";
    sha256 = "99f2202c754f856ba9718e8c9fb6aa13fe87b77b1aa9e2aa14878caa00ddc52f";
  };

  buildType = "ament_python";
  checkInputs = [ ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.catkin-pkg ];
  passthru.rosExecDepends = [ ament-index-python python-qt-binding tango-icons-vendor ];

  meta = {
    description = "qt_gui provides the infrastructure for an integrated graphical user interface based on Qt.
    It is extensible with Python- and C++-based plugins (implemented in separate packages) which can contribute arbitrary widgets.
    It requires either PyQt6 or PySide6 bindings.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
