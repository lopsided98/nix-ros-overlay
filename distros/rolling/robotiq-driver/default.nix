
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-clang-format, ament-clang-tidy, ament-cmake, ament-cmake-copyright, ament-cmake-gmock, ament-cmake-lint-cmake, ament-lint-auto, ament-lint-common, hardware-interface, lifecycle-msgs, pluginlib, rclcpp, rclcpp-lifecycle, robotiq-grippers-sdk-vendor, robotiq-test-support }:
buildRosPackage {
  pname = "ros-rolling-robotiq-driver";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/rolling/robotiq_driver/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "5262312a51b69734ec112e15f28e968717ddf7e03f57259258bffa52f1edae6a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-clang-format ament-clang-tidy ament-cmake-copyright ament-cmake-gmock ament-cmake-lint-cmake ament-lint-auto ament-lint-common robotiq-test-support ];
  propagatedBuildInputs = [ hardware-interface lifecycle-msgs pluginlib rclcpp rclcpp-lifecycle robotiq-grippers-sdk-vendor ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ hardware-interface lifecycle-msgs pluginlib rclcpp rclcpp-lifecycle robotiq-grippers-sdk-vendor ];

  meta = {
    description = "ROS2 driver package for the Robotiq gripper.";
    license = with lib.licenses; [ bsd3 ];
  };
}
