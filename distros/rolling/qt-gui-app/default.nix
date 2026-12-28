
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, python3Packages, qt-gui }:
buildRosPackage {
  pname = "ros-rolling-qt-gui-app";
  version = "3.0.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/qt_gui_core-release/archive/release/rolling/qt_gui_app/3.0.6-1.tar.gz";
    name = "3.0.6-1.tar.gz";
    sha256 = "e5563d7372f903cc58927b8ba2bc79f81e6b7ea5a0b9fb7d5285ac0c115fe5fe";
  };

  buildType = "ament_python";
  checkInputs = [ ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  passthru.rosExecDepends = [ ament-index-python qt-gui ];

  meta = {
    description = "qt_gui_app provides the main to start an instance of the integrated graphical user interface provided by qt_gui.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
