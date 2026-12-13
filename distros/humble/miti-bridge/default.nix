
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, launch-ros, libmiti, rclcpp, rcpputils, rmw, ros2launch, rosgraph-msgs, rosidl-typesupport-introspection-cpp, sensor-msgs, std-msgs, std-srvs, tf2-msgs }:
buildRosPackage {
  pname = "ros-humble-miti-bridge";
  version = "0.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/miti_sdk-release/archive/release/humble/miti_bridge/0.1.3-1.tar.gz";
    name = "0.1.3-1.tar.gz";
    sha256 = "ee0f7305f4fa1cf99acddb3dd59d5cde14c01f5afebda5aebff00d092d4f9030";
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
