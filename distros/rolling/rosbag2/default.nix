
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-gmock, ament-cmake-ros, ament-cmake-ros-core, ament-index-cpp, ament-lint-auto, ament-lint-common, composition-interfaces, rclcpp, rclcpp-components, rcpputils, ros2bag, rosbag2-compression, rosbag2-compression-zstd, rosbag2-cpp, rosbag2-interfaces, rosbag2-py, rosbag2-storage, rosbag2-storage-default-plugins, rosbag2-test-common, rosbag2-tests, rosbag2-transport, test-msgs }:
buildRosPackage {
  pname = "ros-rolling-rosbag2";
  version = "0.36.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosbag2-release/archive/release/rolling/rosbag2/0.36.0-1.tar.gz";
    name = "0.36.0-1.tar.gz";
    sha256 = "7f850e17ff0390150ba0c57b02c3b44f7e70d6ff3eff01cb8c5e647f6f846c16";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros ament-cmake-ros-core ];
  checkInputs = [ ament-cmake-gmock ament-index-cpp ament-lint-auto ament-lint-common composition-interfaces rcpputils rosbag2-cpp rosbag2-interfaces rosbag2-storage rosbag2-test-common rosbag2-tests test-msgs ];
  propagatedBuildInputs = [ rclcpp rclcpp-components rosbag2-transport ];
  nativeBuildInputs = [ ament-cmake-ros ament-cmake-ros-core ];
  passthru.rosExecDepends = [ rclcpp rclcpp-components ros2bag rosbag2-compression rosbag2-compression-zstd rosbag2-cpp rosbag2-py rosbag2-storage rosbag2-storage-default-plugins rosbag2-transport ];

  meta = {
    description = "Meta package for rosbag2 related packages, providing the rosbag2::Player and rosbag2::Recorder composable nodes";
    license = with lib.licenses; [ asl20 ];
  };
}
