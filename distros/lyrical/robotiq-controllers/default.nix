
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, controller-interface, hardware-interface, parallel-gripper-controller, rclcpp-action, realtime-tools, robotiq-driver, robotiq-msgs, robotiq-test-support, ros-environment, sensor-msgs, std-srvs, tinyxml2-vendor }:
buildRosPackage {
  pname = "ros-lyrical-robotiq-controllers";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/lyrical/robotiq_controllers/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "2afcb7034f3cc9127d447d2499b152590c27f03ad477672fdfe3b786763ab496";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common robotiq-test-support ];
  propagatedBuildInputs = [ controller-interface hardware-interface parallel-gripper-controller rclcpp-action realtime-tools robotiq-driver robotiq-msgs sensor-msgs std-srvs tinyxml2-vendor ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ controller-interface hardware-interface parallel-gripper-controller rclcpp-action realtime-tools robotiq-driver robotiq-msgs sensor-msgs std-srvs tinyxml2-vendor ];

  meta = {
    description = "Controllers for the Robotiq gripper.";
    license = with lib.licenses; [ bsd3 ];
  };
}
