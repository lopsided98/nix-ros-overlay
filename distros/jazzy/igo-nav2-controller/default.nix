
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-gtest, ament-index-python, geometry-msgs, lifecycle-msgs, nav-msgs, nav2-controller, nav2-core, nav2-costmap-2d, nav2-msgs, pluginlib, python3, python3Packages, rcl-interfaces, rclcpp, rclcpp-lifecycle, rclpy, std-msgs, tf2, tf2-geometry-msgs, tf2-ros, tf2-ros-py }:
buildRosPackage {
  pname = "ros-jazzy-igo-nav2-controller";
  version = "0.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/igo_nav2_controller-release/archive/release/jazzy/igo_nav2_controller/0.1.0-1.tar.gz";
    name = "0.1.0-1.tar.gz";
    sha256 = "e66ec1ba126978f83584fe977cf1b62114d24cc7840abe09d8d82a71662a1980";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ action-msgs ament-cmake-gtest ament-index-python lifecycle-msgs nav2-controller nav2-msgs python3 python3Packages.pyyaml rclpy tf2-ros-py ];
  propagatedBuildInputs = [ geometry-msgs nav-msgs nav2-core nav2-costmap-2d pluginlib rcl-interfaces rclcpp rclcpp-lifecycle std-msgs tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ geometry-msgs nav-msgs nav2-core nav2-costmap-2d pluginlib rcl-interfaces rclcpp rclcpp-lifecycle std-msgs tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "CPU information-geometric Ackermann local controller plugin for Nav2 Jazzy.";
    license = with lib.licenses; [ bsd3 ];
  };
}
