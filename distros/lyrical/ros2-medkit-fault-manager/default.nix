
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-clang-tidy, ament-cmake-gtest, ament-cmake-pytest, ament-index-python, ament-lint-auto, ament-lint-common, launch, launch-ros, launch-testing-ament-cmake, launch-testing-ros, nlohmann_json, openssl, python3Packages, rcl-yaml-param-parser, rclcpp, ros2-medkit-cmake, ros2-medkit-fault-detection, ros2-medkit-msgs, ros2-medkit-serialization, rosbag2-cpp, rosbag2-py, rosbag2-storage, rosbag2-storage-default-plugins, rosbag2-storage-mcap, sensor-msgs, sqlite, std-msgs, yaml-cpp-vendor }:
buildRosPackage {
  pname = "ros-lyrical-ros2-medkit-fault-manager";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/lyrical/ros2_medkit_fault_manager/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "17ee8f8aa3b1474f5a19b511335a37daa311c0bdef43e033f82457f4fddb93e1";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-medkit-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-clang-tidy ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common launch-ros launch-testing-ament-cmake launch-testing-ros python3Packages.psycopg2 python3Packages.pytest rosbag2-py rosbag2-storage-default-plugins rosbag2-storage-mcap sensor-msgs std-msgs ];
  propagatedBuildInputs = [ ament-index-python launch launch-ros nlohmann_json openssl rcl-yaml-param-parser rclcpp ros2-medkit-fault-detection ros2-medkit-msgs ros2-medkit-serialization rosbag2-cpp rosbag2-storage rosbag2-storage-default-plugins rosbag2-storage-mcap sqlite yaml-cpp-vendor ];
  nativeBuildInputs = [ ament-cmake ros2-medkit-cmake ];

  meta = {
    description = "Central fault manager node for ros2_medkit fault management system";
    license = with lib.licenses; [ asl20 ];
  };
}
