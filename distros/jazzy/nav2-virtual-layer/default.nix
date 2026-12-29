
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-cpp, geometry-msgs, nav2-costmap-2d, pluginlib, rclcpp, rosidl-default-generators, rosidl-default-runtime, std-msgs, std-srvs, tf2-geometry-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-jazzy-nav2-virtual-layer";
  version = "0.0.2-r1";

  src = fetchurl {
    url = "https://github.com/SherifFathey/nav2-virtual-layer-release/archive/release/jazzy/nav2_virtual_layer/0.0.2-1.tar.gz";
    name = "0.0.2-1.tar.gz";
    sha256 = "68c9ac8f7bff1dbbf8c40c8a67d2e68d25fc7674bf6e70188eaf48e09933aa79";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  propagatedBuildInputs = [ ament-index-cpp geometry-msgs nav2-costmap-2d pluginlib rclcpp std-msgs std-srvs tf2-geometry-msgs tf2-ros visualization-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ ament-index-cpp geometry-msgs nav2-costmap-2d pluginlib rclcpp rosidl-default-runtime std-msgs std-srvs tf2-geometry-msgs tf2-ros visualization-msgs ];

  meta = {
    description = "Virtual restriction layer for Nav2 costmap";
    license = with lib.licenses; [ asl20 ];
  };
}
