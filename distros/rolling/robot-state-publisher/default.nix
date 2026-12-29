
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-ros-core, ament-index-python, ament-lint-auto, ament-lint-common, builtin-interfaces, geometry-msgs, kdl-parser, launch, launch-ros, launch-testing, launch-testing-ament-cmake, launch-testing-ros, orocos-kdl, python3Packages, rcl-interfaces, rclcpp, rclcpp-components, rclpy, sensor-msgs, std-msgs, tf2-ros, tf2-ros-py, urdf }:
buildRosPackage {
  pname = "ros-rolling-robot-state-publisher";
  version = "3.6.5-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robot_state_publisher-release/archive/release/rolling/robot_state_publisher/3.6.5-1.tar.gz";
    name = "3.6.5-1.tar.gz";
    sha256 = "f7ca35c18c36d60f355998c31fa80247da90ca6a59cfff326dc50ecc948786cd";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-ros-core ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common launch-testing launch-testing-ament-cmake launch-testing-ros python3Packages.pytest rclpy tf2-ros-py ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs kdl-parser orocos-kdl rcl-interfaces rclcpp rclcpp-components sensor-msgs std-msgs tf2-ros urdf ];
  nativeBuildInputs = [ ament-cmake ament-cmake-ros-core ];
  passthru.rosExecDepends = [ ament-index-python builtin-interfaces geometry-msgs kdl-parser launch launch-ros rcl-interfaces rclcpp rclcpp-components sensor-msgs std-msgs tf2-ros urdf ];

  meta = {
    description = "Publishes the 3D poses of the robot links to tf2, from the joint states and a kinematic tree model (URDF) of the robot.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
