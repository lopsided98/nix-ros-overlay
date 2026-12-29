
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, backward-ros, rosidl-default-generators, rosidl-default-runtime, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-nav-2d-msgs";
  version = "1.5.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/navigation2-release/archive/release/lyrical/nav_2d_msgs/1.5.4-1.tar.gz";
    name = "1.5.4-1.tar.gz";
    sha256 = "6aa5698552187470ce7442cd0550b644ee5b550e35d7419b0d3434719876011d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  propagatedBuildInputs = [ backward-ros std-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ backward-ros rosidl-default-runtime std-msgs ];

  meta = {
    description = "Basic message types for two dimensional navigation, extending from geometry_msgs::Pose.";
    license = with lib.licenses; [ bsd3 ];
  };
}
