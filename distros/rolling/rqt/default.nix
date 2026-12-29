
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3Packages, rqt-gui, rqt-gui-cpp, rqt-gui-py, rqt-py-common }:
buildRosPackage {
  pname = "ros-rolling-rqt";
  version = "2.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rqt-release/archive/release/rolling/rqt/2.1.0-1.tar.gz";
    name = "2.1.0-1.tar.gz";
    sha256 = "f626abbc6987371eb036049c6badaa29eadd9b42b12870b82617ae30c94061d1";
  };

  buildType = "ament_python";
  checkInputs = [ python3Packages.pytest ];
  passthru.rosExecDepends = [ rqt-gui rqt-gui-cpp rqt-gui-py rqt-py-common ];

  meta = {
    description = "rqt is a Qt-based framework for GUI development for ROS.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
