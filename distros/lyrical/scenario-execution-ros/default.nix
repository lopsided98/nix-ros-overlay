
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, py-trees, py-trees-ros, py-trees-ros-interfaces, python3Packages, rcl-interfaces, rclpy, rosgraph-msgs, scenario-execution, visualization-msgs, xacro }:
buildRosPackage {
  pname = "ros-lyrical-scenario-execution-ros";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/scenario_execution-release/archive/release/lyrical/scenario_execution_ros/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "c537c26e5307f687c2906017060aece8947715878abdd4d48ea1e4dddd3062e2";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.transforms3d scenario-execution ];
  passthru.rosExecDepends = [ py-trees py-trees-ros py-trees-ros-interfaces rcl-interfaces rclpy rosgraph-msgs scenario-execution visualization-msgs xacro ];

  meta = {
    description = "Scenario Execution for ROS";
    license = with lib.licenses; [ asl20 ];
  };
}
