
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-cpp, pluginlib, rcf-hardware-interface, rcf-standard-driver-interface, rclcpp, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-fake-driver";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_fake_driver/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "f0befa6147d3c6aad462711e2004e0336f852bc54a78b7d57c4842814dab3335";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ ament-index-cpp pluginlib rcf-hardware-interface rcf-standard-driver-interface rclcpp yaml-cpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp pluginlib rcf-hardware-interface rcf-standard-driver-interface rclcpp ];

  meta = {
    description = "Fake servo driver plugin for testing rcf_standard_hardware without real hardware.";
    license = with lib.licenses; [ asl20 ];
  };
}
