
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gen-version-h, ament-cmake-gmock, backward-ros, control-msgs, fmt, joint-limits, libstatistics-collector, lifecycle-msgs, pal-statistics, pluginlib, rclcpp, rclcpp-lifecycle, rcpputils, rcutils, realtime-tools, ros2-control-cmake, ros2-control-test-assets, sdformat-urdf, tinyxml-2, urdf }:
buildRosPackage {
  pname = "ros-jazzy-hardware-interface";
  version = "4.50.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_control-release/archive/release/jazzy/hardware_interface/4.50.0-1.tar.gz";
    name = "4.50.0-1.tar.gz";
    sha256 = "2e6170f50c0e596300e07e34b395e826720c9ccff33ed633bf883bfcbaf9f4ee";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gen-version-h ros2-control-cmake ];
  checkInputs = [ ament-cmake-gmock ros2-control-test-assets ];
  propagatedBuildInputs = [ backward-ros control-msgs fmt joint-limits libstatistics-collector lifecycle-msgs pal-statistics pluginlib rclcpp rclcpp-lifecycle rcpputils rcutils realtime-tools tinyxml-2 urdf ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gen-version-h ];
  passthru.rosExecDepends = [ backward-ros control-msgs joint-limits libstatistics-collector lifecycle-msgs pal-statistics pluginlib rclcpp rclcpp-lifecycle rcpputils rcutils realtime-tools sdformat-urdf urdf ];

  meta = {
    description = "Base classes for hardware abstraction and tooling for them";
    license = with lib.licenses; [ asl20 ];
  };
}
