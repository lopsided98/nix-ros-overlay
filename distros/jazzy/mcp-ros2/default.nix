
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-gtest, ament-index-cpp, boost, diagnostic-msgs, example-interfaces, geometry-msgs, launch, lifecycle-msgs, mcp-cpp-sdk, nav-msgs, nlohmann_json, openssl, rcl, rcl-action, rcl-interfaces, rclcpp, rclcpp-action, rclcpp-lifecycle, rcpputils, rmw, ros2bag, ros2launch, ros2run, rosbag2-interfaces, rosbag2-storage-default-plugins, rosidl-runtime-c, rosidl-runtime-cpp, rosidl-typesupport-cpp, rosidl-typesupport-introspection-cpp, sensor-msgs, std-msgs, test-msgs, tf2, tf2-ros, zlib }:
buildRosPackage {
  pname = "ros-jazzy-mcp-ros2";
  version = "0.1.1-r1";

  src = fetchurl {
    url = "https://github.com/yurirocha15/mcp_ros2-release/archive/release/jazzy/mcp_ros2/0.1.1-1.tar.gz";
    name = "0.1.1-1.tar.gz";
    sha256 = "698943c656e82aa1633078982b2991fa234ab2739c634c11c9d6c894e34bd533";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake boost nlohmann_json openssl zlib ];
  checkInputs = [ ament-cmake-gtest example-interfaces launch rclcpp-lifecycle std-msgs test-msgs ];
  propagatedBuildInputs = [ action-msgs ament-index-cpp diagnostic-msgs geometry-msgs lifecycle-msgs mcp-cpp-sdk nav-msgs rcl rcl-action rcl-interfaces rclcpp rclcpp-action rcpputils rmw rosidl-runtime-c rosidl-runtime-cpp rosidl-typesupport-cpp rosidl-typesupport-introspection-cpp sensor-msgs tf2 tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ action-msgs ament-index-cpp diagnostic-msgs geometry-msgs lifecycle-msgs mcp-cpp-sdk nav-msgs rcl rcl-action rcl-interfaces rclcpp rclcpp-action rcpputils rmw ros2bag ros2launch ros2run rosbag2-interfaces rosbag2-storage-default-plugins rosidl-runtime-c rosidl-runtime-cpp rosidl-typesupport-cpp rosidl-typesupport-introspection-cpp sensor-msgs tf2 tf2-ros ];

  meta = {
    description = "An MCP server for ROS 2: it lets AI agents inspect a running ROS 2 system and act on it,
    as a node of its own. Topics, services, actions, parameters and transforms of any installed
    interface type, as JSON.";
    license = with lib.licenses; [ asl20 ];
  };
}
