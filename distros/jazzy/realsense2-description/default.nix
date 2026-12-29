
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, launch-ros, rclcpp, rclcpp-components, realsense2-camera-msgs, xacro }:
buildRosPackage {
  pname = "ros-jazzy-realsense2-description";
  version = "4.59.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/realsense-ros-release/archive/release/jazzy/realsense2_description/4.59.2-1.tar.gz";
    name = "4.59.2-1.tar.gz";
    sha256 = "49609af0e315f777710b2518777c5336d4a69af1c50e0e76d53f01b27cddfb61";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ rclcpp rclcpp-components realsense2-camera-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ launch-ros rclcpp rclcpp-components realsense2-camera-msgs xacro ];

  meta = {
    description = "RealSense description package for RealSense 3D D400 cameras";
    license = with lib.licenses; [ asl20 ];
  };
}
