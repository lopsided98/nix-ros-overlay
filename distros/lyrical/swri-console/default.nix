
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-copyright, ament-cmake-gtest, ament-lint-auto, ament-lint-common, qt5or6, rcl-interfaces, rclcpp, rcutils, rmw, rosbag2-compression-zstd, rosbag2-storage, rosbag2-storage-default-plugins, rosbag2-storage-mcap, rosbag2-transport }:
buildRosPackage {
  pname = "ros-lyrical-swri-console";
  version = "2.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/swri_console-release/archive/release/lyrical/swri_console/2.4.1-1.tar.gz";
    name = "2.4.1-1.tar.gz";
    sha256 = "99d8c1b62220bd51880f9cfc563a1744c785d69b249beb040321fb99610906a2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-copyright ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ qt5or6.qtbase rcl-interfaces rclcpp rcutils rmw rosbag2-compression-zstd rosbag2-storage rosbag2-storage-default-plugins rosbag2-storage-mcap rosbag2-transport ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "A rosout GUI viewer developed at Southwest Research Institute as an
     alternative to rqt_console.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
