
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-index-cpp, ament-index-python, ament-lint-auto, ament-lint-common, eigen, geometry-msgs, launch, launch-ros, python3Packages, rclcpp, rclpy, robotiq-description, robotiq-tactile-sdk-vendor, rosidl-default-generators, rosidl-default-runtime, rviz2, sensor-msgs, std-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-lyrical-robotiq-tsf";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/lyrical/robotiq_tsf/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "e17e88616e06f88fe1ddc2f5f1e99d9d014c79493cc1d34c640798c48ea1db4b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-index-python ament-lint-auto ament-lint-common python3Packages.pytest ];
  propagatedBuildInputs = [ ament-index-cpp eigen python3Packages.numpy rclcpp robotiq-tactile-sdk-vendor rosidl-default-generators sensor-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp geometry-msgs launch launch-ros rclcpp rclpy robotiq-description robotiq-tactile-sdk-vendor rosidl-default-runtime rviz2 sensor-msgs std-msgs tf2-ros visualization-msgs ];

  meta = {
    description = "ROS 2 tactile sensing package for the Robotiq TSF-85 (Humble, Jazzy, Lyrical).";
    license = with lib.licenses; [ bsd3 mit ];
  };
}
