
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, builtin-interfaces, geometry-msgs, python-qt-binding, python3Packages, rclpy, rosbag2, rqt-bag, rqt-gui, rqt-gui-py, rqt-plot, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-rolling-rqt-bag-plugins";
  version = "2.4.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rqt_bag-release/archive/release/rolling/rqt_bag_plugins/2.4.0-1.tar.gz";
    name = "2.4.0-1.tar.gz";
    sha256 = "e3a7d2b2c6ab2c8fd7cca2eb1ba421a3384a6eb22a3cfeebc41586a8ba935d86";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.numpy python3Packages.pillow python3Packages.pycairo ];
  passthru.rosExecDepends = [ ament-index-python builtin-interfaces geometry-msgs python-qt-binding rclpy rosbag2 rqt-bag rqt-gui rqt-gui-py rqt-plot sensor-msgs std-msgs ];

  meta = {
    description = "rqt_bag_plugins provides GUI plugins for rqt_bag to display various message types, such as images and plots of numeric data.";
    license = with lib.licenses; [ bsdOriginal hpnd ];
  };
}
