
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, rcf-hardware-interface, rclcpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-standard-driver-interface";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_standard_driver_interface/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "49d6953c3f86ed7ec3a57c23e4921d115d6e7a0500299509fbd31d01fe21db76";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ rcf-hardware-interface rclcpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rcf-hardware-interface rclcpp ];

  meta = {
    description = "Abstract driver plugin interface for RCF robots, covering servo enable/disable,
    servo/force-torque/IMU state and command exchange.";
    license = with lib.licenses; [ asl20 ];
  };
}
