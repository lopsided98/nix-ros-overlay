
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-index-cpp, ament-index-python, ament-lint-auto, ament-lint-common, eigen, geometry-msgs, launch, launch-ros, python3Packages, rclcpp, rclpy, robotiq-description, robotiq-tactile-sdk-vendor, rosidl-default-generators, rosidl-default-runtime, rviz2, sensor-msgs, std-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-rolling-robotiq-tsf";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/rolling/robotiq_tsf/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "1fd0c95677c92a62caf0b9dd996fbe537ffa22ba2ae9385ae045cd2617d33726";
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
