
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-lint-cmake, ament-cmake-xmllint, ament-lint-auto, cli11, geometry-msgs, mrpt-libros-bridge, mrpt-maps, mrpt-obs, nav-msgs, rclcpp, rosbag2-cpp, rosbag2-storage, rosbag2-storage-default-plugins, rosbag2-storage-mcap, sensor-msgs, std-msgs, tf2, tf2-msgs }:
buildRosPackage {
  pname = "ros-lyrical-rawlog2rosbag";
  version = "4.3.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_ros_bridge-release/archive/release/lyrical/rawlog2rosbag/4.3.1-1.tar.gz";
    name = "4.3.1-1.tar.gz";
    sha256 = "e115b295645115c2aea02574b3e6e32ca027f0383d3cfb61d8e13075450a26af";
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
