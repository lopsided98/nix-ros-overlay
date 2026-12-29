
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-clang-tidy, ament-cmake-gtest, ament-lint-auto, ament-lint-common, launch-testing-ament-cmake, launch-testing-ros, rcl-interfaces, rclcpp, rclcpp-lifecycle, rclpy, ros2-medkit-cmake, ros2-medkit-fault-detection, ros2-medkit-fault-manager, ros2-medkit-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-ros2-medkit-fault-reporter";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/jazzy/ros2_medkit_fault_reporter/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "3acded8000fd2215ba1b7bbec76007e628e4e08d8ffbdbe27a1943e0b456127b";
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
