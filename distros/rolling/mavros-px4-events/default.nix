
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, diagnostic-updater, geographiclib, geometry-msgs, libmavconn, mavlink, mavros, mavros-msgs, pluginlib, rcl-interfaces, rclcpp, rcpputils, sensor-msgs, tf2-eigen, tf2-ros, xz }:
buildRosPackage {
  pname = "ros-rolling-mavros-px4-events";
  version = "2.18.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mavros-release/archive/release/rolling/mavros_px4_events/2.18.0-1.tar.gz";
    name = "2.18.0-1.tar.gz";
    sha256 = "33d429674d0da584651f71a9b2a42c4dfa7354fea24688567c60e17061c9c22d";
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
