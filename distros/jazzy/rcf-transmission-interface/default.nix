
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, fmt, hardware-interface, pluginlib, rclcpp, transmission-interface, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-transmission-interface";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_transmission_interface/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "fb2d1e2369a64456f4cf1c2a3b6c71ba782a7aa477e50d7bbbe34966d9b194b7";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ fmt hardware-interface pluginlib rclcpp transmission-interface yaml-cpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ hardware-interface pluginlib rclcpp transmission-interface ];

  meta = {
    description = "Pluginlib transmission implementation that loads simple transmission parameters from the robot description.";
    license = with lib.licenses; [ asl20 ];
  };
}
