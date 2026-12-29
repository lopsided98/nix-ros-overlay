
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-python, ament-lint-auto, ament-lint-common, eigen, eigen3-cmake-module, geometry-msgs, python3Packages, rclcpp, rclpy, sensor-msgs, sensor-msgs-py, tf2, tf2-geometry-msgs, tf2-py, tf2-ros-py }:
buildRosPackage {
  pname = "ros-rolling-laser-geometry";
  version = "3.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/laser_geometry-release/archive/release/rolling/laser_geometry/3.1.0-1.tar.gz";
    name = "3.1.0-1.tar.gz";
    sha256 = "72d58b71c4ed6870429571c44057f5dba7649131e3d0ba10bc4801aa72471934";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python tf2-geometry-msgs ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common tf2-py tf2-ros-py ];
  propagatedBuildInputs = [ eigen eigen3-cmake-module geometry-msgs python3Packages.numpy rclcpp sensor-msgs tf2 ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python eigen3-cmake-module ];
  passthru.rosExecDepends = [ geometry-msgs rclcpp rclpy sensor-msgs sensor-msgs-py tf2 ];

  meta = {
    description = "Converts a sensor_msgs/LaserScan into a sensor_msgs/PointCloud2, accounting for the skew of moving robots or tilting laser scanners.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
