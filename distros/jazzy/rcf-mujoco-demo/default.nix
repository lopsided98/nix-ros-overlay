
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, controller-interface, controller-manager, joint-state-broadcaster, launch, launch-ros, pluginlib, rcf-hardware-interface, rcf-mujoco, rcf-mujoco-hardware, rclcpp, rclcpp-lifecycle, robot-state-publisher, xacro }:
buildRosPackage {
  pname = "ros-jazzy-rcf-mujoco-demo";
  version = "0.0.1-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_mujoco-release/archive/release/jazzy/rcf_mujoco_demo/0.0.1-1.tar.gz";
    name = "0.0.1-1.tar.gz";
    sha256 = "f3b18fe407c7c859217708663a8b5bc0f1396638c9ecc867af1758b3adc2c98d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ controller-interface controller-manager joint-state-broadcaster launch launch-ros pluginlib rcf-hardware-interface rcf-mujoco rcf-mujoco-hardware rclcpp rclcpp-lifecycle robot-state-publisher xacro ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Self-contained MuJoCo demo for the rcf_mujoco and rcf_mujoco_hardware packages: a two-joint arm
    simulated in MuJoCo, controlled by the rcf_mujoco plugin, visualized with robot_state_publisher.";
    license = with lib.licenses; [ asl20 ];
  };
}
