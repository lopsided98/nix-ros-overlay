
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-clang-tidy, ament-cmake-gtest, ament-lint-auto, ament-lint-common, launch-testing-ament-cmake, launch-testing-ros, rcl-interfaces, rclcpp, rclcpp-lifecycle, rclpy, ros2-medkit-cmake, ros2-medkit-fault-detection, ros2-medkit-fault-manager, ros2-medkit-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-humble-ros2-medkit-fault-reporter";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/humble/ros2_medkit_fault_reporter/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "7b6f21fae4cf9d5811ca4da78659b7791d17aa8a0214b5009a37f57ecbc33c32";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-medkit-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-clang-tidy ament-cmake-gtest ament-lint-auto ament-lint-common launch-testing-ament-cmake launch-testing-ros rcl-interfaces rclpy ros2-medkit-fault-manager std-msgs ];
  propagatedBuildInputs = [ rclcpp rclcpp-lifecycle ros2-medkit-fault-detection ros2-medkit-msgs ];
  nativeBuildInputs = [ ament-cmake ros2-medkit-cmake ];
  passthru.rosExecDepends = [ rclcpp rclcpp-lifecycle ros2-medkit-fault-detection ros2-medkit-msgs ];

  meta = {
    description = "Client library for easy fault reporting with local filtering";
    license = with lib.licenses; [ asl20 ];
  };
}
