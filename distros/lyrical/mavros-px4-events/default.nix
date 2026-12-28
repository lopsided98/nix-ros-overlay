
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, diagnostic-updater, geographiclib, geometry-msgs, libmavconn, mavlink, mavros, mavros-msgs, pluginlib, rcl-interfaces, rclcpp, rcpputils, sensor-msgs, tf2-eigen, tf2-ros, xz }:
buildRosPackage {
  pname = "ros-lyrical-mavros-px4-events";
  version = "2.18.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mavros-release/archive/release/lyrical/mavros_px4_events/2.18.0-1.tar.gz";
    name = "2.18.0-1.tar.gz";
    sha256 = "c896ba089923c1af9b57feaa45329fe1487206ac763616c78084d2d18ea7bf4a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ diagnostic-updater geographiclib geometry-msgs libmavconn mavlink mavros mavros-msgs pluginlib rcl-interfaces rclcpp rcpputils sensor-msgs tf2-eigen tf2-ros xz ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ diagnostic-updater geometry-msgs libmavconn mavlink mavros mavros-msgs pluginlib rcl-interfaces rclcpp rcpputils sensor-msgs tf2-eigen tf2-ros ];

  meta = {
    description = "Optional PX4 event decoding plugin for MAVROS.";
    license = with lib.licenses; [ bsdOriginal gpl3Only lgpl3Only ];
  };
}
