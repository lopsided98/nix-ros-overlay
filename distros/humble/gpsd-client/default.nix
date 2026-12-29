
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-index-python, ament-lint-auto, ament-lint-common, builtin-interfaces, composition-interfaces, gps-msgs, gps-tools, gpsd, launch, launch-ros, launch-testing, launch-testing-ament-cmake, lifecycle-msgs, pkg-config, python3Packages, rclcpp, rclcpp-components, rclcpp-lifecycle, rclpy, ros-environment, ros2component, sensor-msgs }:
buildRosPackage {
  pname = "ros-humble-gpsd-client";
  version = "4.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/gps_umd-release/archive/release/humble/gpsd_client/4.1.0-1.tar.gz";
    name = "4.1.0-1.tar.gz";
    sha256 = "a920fce2c813000660c5fb1ed5ce498a555dcf515ce6baf926a62bcc9d9a3ad1";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake pkg-config ros-environment ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common builtin-interfaces composition-interfaces launch-testing launch-testing-ament-cmake lifecycle-msgs rclpy ros2component ];
  propagatedBuildInputs = [ gps-msgs gpsd python3Packages.pyyaml rclcpp rclcpp-components rclcpp-lifecycle sensor-msgs ];
  nativeBuildInputs = [ ament-cmake pkg-config ];
  passthru.rosExecDepends = [ ament-index-python gps-msgs gps-tools launch launch-ros rclcpp rclcpp-components rclcpp-lifecycle sensor-msgs ];

  meta = {
    description = "Connects to a GPSd server and broadcasts GPS fixes
   using the NavSatFix or GPSFix messages";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
