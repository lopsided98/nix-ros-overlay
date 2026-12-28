
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3Packages, rqt-gui, rqt-gui-cpp, rqt-gui-py, rqt-py-common }:
buildRosPackage {
  pname = "ros-jazzy-rqt";
  version = "1.6.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rqt-release/archive/release/jazzy/rqt/1.6.4-1.tar.gz";
    name = "1.6.4-1.tar.gz";
    sha256 = "ca5c538a190ff4368fd67a7b8bb87f29bce38fbc9eee86abfecc1ec940a06a77";
  };

  buildType = "ament_python";
  checkInputs = [ python3Packages.pytest ];
  passthru.rosExecDepends = [ rqt-gui rqt-gui-cpp rqt-gui-py rqt-py-common ];

  meta = {
    description = "rqt is a Qt-based framework for GUI development for ROS.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
