
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, backward-ros, control-msgs, hardware-interface, pluginlib, rcf-common, rcf-fake-driver, rcf-hardware-interface, rcf-joint-limits-interface, rcf-standard-driver-interface, rcf-transmission-interface, rclcpp, rclcpp-lifecycle, realtime-tools, sensor-msgs, std-srvs, transmission-interface, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-standard-hardware";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_standard_hardware/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "44820884d7607ed2d902c64178ffe0524c11c337bf3ef2694e76b99ddb462673";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ backward-ros control-msgs hardware-interface pluginlib rcf-common rcf-hardware-interface rcf-joint-limits-interface rcf-standard-driver-interface rcf-transmission-interface rclcpp rclcpp-lifecycle realtime-tools sensor-msgs std-srvs transmission-interface yaml-cpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ backward-ros control-msgs hardware-interface pluginlib rcf-common rcf-fake-driver rcf-hardware-interface rcf-joint-limits-interface rcf-standard-driver-interface rcf-transmission-interface rclcpp rclcpp-lifecycle realtime-tools sensor-msgs std-srvs transmission-interface ];

  meta = {
    description = "ros2_control system hardware interface for RCF servo-based robots, including a topic based IMU hardware component.";
    license = with lib.licenses; [ asl20 ];
  };
}
