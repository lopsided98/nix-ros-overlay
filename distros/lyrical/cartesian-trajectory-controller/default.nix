
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gmock, backward-ros, control-msgs, controller-interface, controller-manager, generate-parameter-library, geometry-msgs, hardware-interface, hardware-interface-testing, joint-trajectory-controller, kinematics-interface, kinematics-interface-kdl, pluginlib, rclcpp, rclcpp-lifecycle, realtime-tools, ros2-control-cmake, ros2-control-test-assets, trajectory-msgs, urdf }:
buildRosPackage {
  pname = "ros-lyrical-cartesian-trajectory-controller";
  version = "6.11.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_controllers-release/archive/release/lyrical/cartesian_trajectory_controller/6.11.1-1.tar.gz";
    name = "6.11.1-1.tar.gz";
    sha256 = "f18e2ccdd36bad13e00936cabf42c50a6e7d8056ca18d0b33d108ee1ebe47804";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-control-cmake ];
  checkInputs = [ ament-cmake-gmock control-msgs controller-manager hardware-interface-testing kinematics-interface-kdl ros2-control-test-assets ];
  propagatedBuildInputs = [ backward-ros controller-interface generate-parameter-library geometry-msgs hardware-interface joint-trajectory-controller kinematics-interface pluginlib rclcpp rclcpp-lifecycle realtime-tools trajectory-msgs urdf ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ backward-ros controller-interface generate-parameter-library geometry-msgs hardware-interface joint-trajectory-controller kinematics-interface kinematics-interface-kdl pluginlib rclcpp rclcpp-lifecycle realtime-tools trajectory-msgs urdf ];

  meta = {
    description = "Cartesian trajectory generator: interpolates end-effector poses (SLERP + cubic spline)
    and runs differential inverse kinematics into a joint trajectory on top of the joint trajectory
    controller.";
    license = with lib.licenses; [ asl20 ];
  };
}
