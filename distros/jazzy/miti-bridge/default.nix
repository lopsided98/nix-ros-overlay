
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, launch-ros, libmiti, rclcpp, rcpputils, rmw, ros2launch, rosgraph-msgs, rosidl-typesupport-introspection-cpp, sensor-msgs, std-msgs, std-srvs, tf2-msgs }:
buildRosPackage {
  pname = "ros-jazzy-miti-bridge";
  version = "0.1.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/miti_sdk-release/archive/release/jazzy/miti_bridge/0.1.4-1.tar.gz";
    name = "0.1.4-1.tar.gz";
    sha256 = "5418121ca4c2dffda8e93691f2585c4e7dc0a88a713f1e5f49af747ec26f7c59";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake libmiti ];
  checkInputs = [ ament-cmake-gtest sensor-msgs std-msgs std-srvs tf2-msgs ];
  propagatedBuildInputs = [ ament-index-cpp rclcpp rcpputils rmw rosgraph-msgs rosidl-typesupport-introspection-cpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp launch-ros rclcpp rcpputils rmw ros2launch rosgraph-msgs rosidl-typesupport-introspection-cpp ];

  meta = {
    description = "Serves a ROS 2 robot's topics, services, parameters and meshes to MITI over the MITI protocol, on libmiti.";
    license = with lib.licenses; [ mit ];
  };
}
