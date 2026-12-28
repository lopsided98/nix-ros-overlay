
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, hardware-interface, joint-limits, rcf-hardware-interface, rclcpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-joint-limits-interface";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_joint_limits_interface/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "5ed5eb9d4ec128205035b45ecac20a73b6f1e467a45ec2d50b637eac7aa309bc";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ hardware-interface joint-limits rcf-hardware-interface rclcpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ hardware-interface joint-limits rcf-hardware-interface rclcpp ];

  meta = {
    description = "Joint limit enforcement for position, velocity and effort commands that takes the active control mode into account.";
    license = with lib.licenses; [ asl20 ];
  };
}
