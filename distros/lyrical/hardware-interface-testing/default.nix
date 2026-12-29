
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gmock, hardware-interface, lifecycle-msgs, pluginlib, rclcpp, rclcpp-lifecycle, ros2-control-cmake, ros2-control-test-assets }:
buildRosPackage {
  pname = "ros-lyrical-hardware-interface-testing";
  version = "6.14.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_control-release/archive/release/lyrical/hardware_interface_testing/6.14.0-1.tar.gz";
    name = "6.14.0-1.tar.gz";
    sha256 = "e6e89a2695f296fd1de20a4bf1b8843c5979a3899621a4014775e2749deb62fc";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-control-cmake ];
  checkInputs = [ ament-cmake-gmock ];
  propagatedBuildInputs = [ hardware-interface lifecycle-msgs pluginlib rclcpp rclcpp-lifecycle ros2-control-test-assets ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ hardware-interface lifecycle-msgs pluginlib rclcpp rclcpp-lifecycle ros2-control-test-assets ];

  meta = {
    description = "Commonly used test fixtures for the ros2_control framework";
    license = with lib.licenses; [ asl20 ];
  };
}
