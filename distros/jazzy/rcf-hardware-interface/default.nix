
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, control-msgs, controller-interface, hardware-interface, rclcpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-hardware-interface";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_hardware_interface/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "2d710cdd29bb1c1729aae8dccf629ee15b37c3a062f7104c49a116adadf53ddd";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ control-msgs controller-interface hardware-interface rclcpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ control-msgs controller-interface hardware-interface rclcpp ];

  meta = {
    description = "RCF extensions to ros2_control hardware interfaces: control mode definitions and lightweight joint command/state handle types.";
    license = with lib.licenses; [ asl20 ];
  };
}
