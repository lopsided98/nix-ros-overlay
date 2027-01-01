
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-cpp, control-msgs, control-toolbox, glfw3, hardware-interface, mujoco-vendor, pluginlib, rcf-common, rcf-hardware-interface, rcf-joint-limits-interface, rcf-standard-driver-interface, rcf-transmission-interface, rclcpp, rclcpp-lifecycle, realtime-tools, rosgraph-msgs, transmission-interface, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-mujoco-hardware";
  version = "0.0.1-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_mujoco-release/archive/release/jazzy/rcf_mujoco_hardware/0.0.1-1.tar.gz";
    name = "0.0.1-1.tar.gz";
    sha256 = "cda145d8e0356292935b899926af8e42c9912dcd589ad06b2cf3edd49ac68dbd";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ ament-index-cpp control-msgs control-toolbox glfw3 hardware-interface mujoco-vendor pluginlib rcf-common rcf-hardware-interface rcf-joint-limits-interface rcf-standard-driver-interface rcf-transmission-interface rclcpp rclcpp-lifecycle realtime-tools rosgraph-msgs transmission-interface yaml-cpp ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "ros2_control system hardware interface that drives RCF robots inside the MuJoCo physics simulator.";
    license = with lib.licenses; [ asl20 ];
  };
}
