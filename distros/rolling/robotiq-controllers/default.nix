
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, controller-interface, hardware-interface, parallel-gripper-controller, rclcpp-action, realtime-tools, robotiq-driver, robotiq-msgs, robotiq-test-support, ros-environment, sensor-msgs, std-srvs, tinyxml2-vendor }:
buildRosPackage {
  pname = "ros-rolling-robotiq-controllers";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/rolling/robotiq_controllers/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "09681bf15de5f4b59d144b369ec3b2ee06ba7814be9e693689423628734c68f3";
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
