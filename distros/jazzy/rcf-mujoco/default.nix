
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, controller-manager, rcf-mujoco-hardware, rclcpp, realtime-tools }:
buildRosPackage {
  pname = "ros-jazzy-rcf-mujoco";
  version = "0.0.1-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_mujoco-release/archive/release/jazzy/rcf_mujoco/0.0.1-1.tar.gz";
    name = "0.0.1-1.tar.gz";
    sha256 = "e4f64139bdfbc71e261b72de10cc4a78485ebc26dcc181ede49590855b4a181e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ controller-manager rcf-mujoco-hardware rclcpp realtime-tools ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Controller manager executable for running RCF robots inside the MuJoCo simulator.";
    license = with lib.licenses; [ asl20 ];
  };
}
