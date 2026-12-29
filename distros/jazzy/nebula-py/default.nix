
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-pytest, ament-cmake-python, ament-index-python, ament-lint-auto, autoware-cmake, nebula-core-common, nebula-core-ros, nebula-hesai, nebula-hesai-common, nebula-hesai-decoders, nebula-msgs, pandar-msgs, pybind11-vendor, python3, python3Packages, rclcpp, rclpy, ros-environment, rosbag2-py, rosbag2-storage-default-plugins, sensor-msgs }:
buildRosPackage {
  pname = "ros-jazzy-nebula-py";
  version = "1.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/nebula-release/archive/release/jazzy/nebula_py/1.6.0-1.tar.gz";
    name = "1.6.0-1.tar.gz";
    sha256 = "a3c607ac2d4cb1b2e4efd1903477d87f5b7ada759080f67ca5feba88c7dbf8e0";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-python autoware-cmake ros-environment ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto nebula-hesai python3Packages.pytest rosbag2-py rosbag2-storage-default-plugins ];
  propagatedBuildInputs = [ nebula-core-common nebula-core-ros nebula-hesai-common nebula-hesai-decoders nebula-msgs pandar-msgs pybind11-vendor python3 python3Packages.numpy python3Packages.pyyaml rclcpp sensor-msgs ];
  nativeBuildInputs = [ ament-cmake-python autoware-cmake ros-environment ];
  passthru.rosExecDepends = [ ament-index-python nebula-core-common nebula-core-ros nebula-hesai-common nebula-hesai-decoders nebula-msgs pandar-msgs pybind11-vendor rclcpp rclpy sensor-msgs ];

  meta = {
    description = "Python bindings for decoding recorded sensor data with Nebula, without a ROS 2 node";
    license = with lib.licenses; [ asl20 ];
  };
}
