
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, nav2-bringup }:
buildRosPackage {
  pname = "ros-lyrical-turtlebot3-navigation2";
  version = "2.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/turtlebot3-release/archive/release/lyrical/turtlebot3_navigation2/2.4.1-1.tar.gz";
    name = "2.4.1-1.tar.gz";
    sha256 = "06f2c7a299453c7074c837a20031bfcc7f9bde0a54bc4fa468bef5c8bc32af29";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ nav2-bringup ];

  meta = {
    description = "ROS 2 launch scripts for navigation2";
    license = with lib.licenses; [ asl20 ];
  };
}
