
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-lint-cmake, ament-cmake-xmllint, ament-lint-auto, cli11, geometry-msgs, mrpt-libros-bridge, mrpt-maps, mrpt-obs, nav-msgs, rclcpp, rosbag2-cpp, rosbag2-storage, rosbag2-storage-default-plugins, rosbag2-storage-mcap, sensor-msgs, std-msgs, tf2, tf2-msgs }:
buildRosPackage {
  pname = "ros-humble-rawlog2rosbag";
  version = "4.3.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_ros_bridge-release/archive/release/humble/rawlog2rosbag/4.3.1-1.tar.gz";
    name = "4.3.1-1.tar.gz";
    sha256 = "ba8333641b3889a8ee33a8a9ec9193f26147a5ec57955c47c0b699305995c7d6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-cmake-lint-cmake ament-cmake-xmllint ament-lint-auto tf2 ];
  propagatedBuildInputs = [ cli11 geometry-msgs mrpt-libros-bridge mrpt-maps mrpt-obs nav-msgs rclcpp rosbag2-cpp rosbag2-storage sensor-msgs std-msgs tf2-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ geometry-msgs mrpt-libros-bridge mrpt-maps mrpt-obs nav-msgs rclcpp rosbag2-cpp rosbag2-storage rosbag2-storage-default-plugins rosbag2-storage-mcap sensor-msgs std-msgs tf2-msgs ];

  meta = {
    description = "CLI tool to convert MRPT rawlog datasets into ROS 2 bags (mcap, sqlite3).";
    license = with lib.licenses; [ bsd3 ];
  };
}
