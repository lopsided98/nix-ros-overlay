
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-clang-tidy, ament-cmake-gtest, ament-cmake-pytest, ament-index-python, ament-lint-auto, ament-lint-common, launch, launch-ros, launch-testing-ament-cmake, launch-testing-ros, nlohmann_json, openssl, python3Packages, rclcpp, ros2-medkit-cmake, ros2-medkit-fault-detection, ros2-medkit-msgs, ros2-medkit-serialization, rosbag2-cpp, rosbag2-py, rosbag2-storage, rosbag2-storage-default-plugins, rosbag2-storage-mcap, sensor-msgs, sqlite, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-ros2-medkit-fault-manager";
  version = "0.7.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/lyrical/ros2_medkit_fault_manager/0.7.2-1.tar.gz";
    name = "0.7.2-1.tar.gz";
    sha256 = "f710a65ab1e6ae0257a2c4ab75daef0665ceb9de600b7f472565ee7572a04863";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-medkit-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-clang-tidy ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common launch-ros launch-testing-ament-cmake launch-testing-ros python3Packages.pytest rosbag2-py rosbag2-storage-default-plugins rosbag2-storage-mcap sensor-msgs std-msgs ];
  propagatedBuildInputs = [ nlohmann_json openssl rclcpp ros2-medkit-fault-detection ros2-medkit-msgs ros2-medkit-serialization rosbag2-cpp rosbag2-storage sqlite ];
  nativeBuildInputs = [ ament-cmake ros2-medkit-cmake ];
  passthru.rosExecDepends = [ ament-index-python launch launch-ros rclcpp ros2-medkit-fault-detection ros2-medkit-msgs ros2-medkit-serialization rosbag2-cpp rosbag2-storage rosbag2-storage-default-plugins rosbag2-storage-mcap ];

  meta = {
    description = "Central fault manager node for ros2_medkit fault management system";
    license = with lib.licenses; [ asl20 ];
  };
}
