
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, launch-ros, libmiti, rclcpp, rcpputils, rmw, ros2launch, rosgraph-msgs, rosidl-typesupport-introspection-cpp, sensor-msgs, std-msgs, std-srvs, tf2-msgs }:
buildRosPackage {
  pname = "ros-jazzy-miti-bridge";
  version = "0.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/miti_sdk-release/archive/release/jazzy/miti_bridge/0.1.3-1.tar.gz";
    name = "0.1.3-1.tar.gz";
    sha256 = "3b17d5a9347f2365b8c284e9b2842b2e6ee1bde560605d69bf6a37a0cac20e13";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake libmiti ];
  checkInputs = [ ament-cmake-gtest sensor-msgs std-msgs std-srvs tf2-msgs ];
  propagatedBuildInputs = [ ament-index-cpp launch-ros rclcpp rcpputils rmw ros2launch rosgraph-msgs rosidl-typesupport-introspection-cpp ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Serves a ROS 2 robot's topics, services, parameters and meshes to MITI over the MITI protocol, on libmiti.";
    license = with lib.licenses; [ mit ];
  };
}
