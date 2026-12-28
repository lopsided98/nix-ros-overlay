
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-python, ament-lint-auto, ament-lint-common, class-loader, geographiclib, gps-msgs, launch, launch-ros, launch-testing, launch-testing-ament-cmake, nav-msgs, rclcpp, rclcpp-components, rclpy, rosbag2-py, rosbag2-storage-default-plugins, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-rolling-gps-tools";
  version = "4.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/gps_umd-release/archive/release/rolling/gps_tools/4.1.0-1.tar.gz";
    name = "4.1.0-1.tar.gz";
    sha256 = "f1c3311f8bb8ed67c8fbb430058bd6ca7a01a6ca1ba2a1821a2877ba83ddd7b9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common class-loader launch-testing launch-testing-ament-cmake std-msgs ];
  propagatedBuildInputs = [ geographiclib nav-msgs rclcpp rclcpp-components sensor-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ gps-msgs launch launch-ros nav-msgs rclcpp rclcpp-components rclpy rosbag2-py rosbag2-storage-default-plugins sensor-msgs ];

  meta = {
    description = "GPS routines for use in GPS drivers";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
