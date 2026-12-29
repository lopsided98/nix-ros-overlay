
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, launch, launch-testing, launch-testing-ros, python3Packages, ros2cli }:
buildRosPackage {
  pname = "ros-jazzy-ros2pkg";
  version = "0.32.14-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2cli-release/archive/release/jazzy/ros2pkg/0.32.14-1.tar.gz";
    name = "0.32.14-1.tar.gz";
    sha256 = "cfdef274ce17b88540bc16749d2a171135d41eb8b892b6a65ce065ace4b431c6";
  };

  buildType = "ament_python";
  checkInputs = [ ament-flake8 ament-pep257 ament-xmllint launch launch-testing launch-testing-ros python3Packages.pytest python3Packages.pytest-timeout ];
  propagatedBuildInputs = [ python3Packages.catkin-pkg python3Packages.empy python3Packages.importlib-resources python3Packages.setuptools ];
  passthru.rosExecDepends = [ ament-copyright ament-index-python ros2cli ];

  meta = {
    description = "The pkg command for ROS 2 command line tools.";
    license = with lib.licenses; [ asl20 ];
  };
}
