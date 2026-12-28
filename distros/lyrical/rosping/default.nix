
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-python, boost, launch, launch-ros, launch-testing, launch-testing-ament-cmake, rclcpp, rclpy, ros-environment, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-rosping";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/rosping/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "45a7703f7f4d62dd88d4c2694df1887065a82725d55235984f7c98337f58dc5c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment ];
  checkInputs = [ ament-index-python launch launch-ros launch-testing launch-testing-ament-cmake rclpy ];
  propagatedBuildInputs = [ boost rclcpp std-msgs ];
  nativeBuildInputs = [ ament-cmake ros-environment ];
  passthru.rosExecDepends = [ rclcpp std-msgs ];

  meta = {
    description = "rosping is the tool to send ICMP ECHO_REQUEST to network hosts where roscore is running, and send back to you as rostopic message. <br/>
    For echoing ROS node, use <a href=\"http://wiki.ros.org/rosnode\">rosnode</a>.";
    license = with lib.licenses; [ boost ];
  };
}
