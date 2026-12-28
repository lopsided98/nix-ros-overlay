
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-clang-format, ament-clang-tidy, ament-cmake, ament-cmake-copyright, ament-cmake-gmock, ament-cmake-lint-cmake, ament-lint-auto, ament-lint-common, hardware-interface, lifecycle-msgs, pluginlib, rclcpp, rclcpp-lifecycle, robotiq-grippers-sdk-vendor, robotiq-test-support }:
buildRosPackage {
  pname = "ros-lyrical-robotiq-driver";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/lyrical/robotiq_driver/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "972778f38015910b59774efd27870d9c2dde88164ff38af84977072a455cfa38";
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
