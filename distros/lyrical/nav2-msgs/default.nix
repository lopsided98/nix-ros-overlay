
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, backward-ros, builtin-interfaces, geographic-msgs, geometry-msgs, nav-msgs, nav2-common, rclcpp, rosidl-default-generators, rosidl-default-runtime, std-msgs, unique-identifier-msgs }:
buildRosPackage {
  pname = "ros-lyrical-nav2-msgs";
  version = "1.5.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/navigation2-release/archive/release/lyrical/nav2_msgs/1.5.4-1.tar.gz";
    name = "1.5.4-1.tar.gz";
    sha256 = "03f025c5dd4b99e1a0ff4fe18411648f094b9d3f7498ae564ea4f5bd31a391a6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake nav2-common rosidl-default-generators ];
  propagatedBuildInputs = [ backward-ros builtin-interfaces geographic-msgs geometry-msgs nav-msgs rclcpp std-msgs unique-identifier-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ backward-ros builtin-interfaces geographic-msgs geometry-msgs nav-msgs rclcpp rosidl-default-runtime std-msgs unique-identifier-msgs ];

  meta = {
    description = "Messages and service files for the Nav2 stack";
    license = with lib.licenses; [ asl20 ];
  };
}
