
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, py-trees, python3Packages, rclpy, scenario-execution-ros }:
buildRosPackage {
  pname = "ros-lyrical-scenario-execution-gazebo";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/scenario_execution-release/archive/release/lyrical/scenario_execution_gazebo/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "d41b5346e6dc19c280680632c1b0da350ef80e1e80c861b9c75f3cd0b43be5a7";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.defusedxml python3Packages.transforms3d scenario-execution-ros ];
  passthru.rosExecDepends = [ py-trees rclpy scenario-execution-ros ];

  meta = {
    description = "Scenario Execution library for Gazebo";
    license = with lib.licenses; [ asl20 ];
  };
}
