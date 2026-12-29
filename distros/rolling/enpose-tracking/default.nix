
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, cargo, geometry-msgs, git, rclcpp, tf2, tf2-geometry-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-rolling-enpose-tracking";
  version = "0.3.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/enpose-ros-release/archive/release/rolling/enpose_tracking/0.3.0-1.tar.gz";
    name = "0.3.0-1.tar.gz";
    sha256 = "1d97207b19db2210077c56b893fac6edf805dacc6a1eb1a5ca9abf4131e1e33f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake cargo git ];
  propagatedBuildInputs = [ geometry-msgs rclcpp tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ geometry-msgs rclcpp tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "ROS2 node for the Enpose 6-DoF optical marker tracking system.
    Connects to an Enpose sensor, streams marker poses, and publishes them as
    PoseStamped messages and TF transforms.";
    license = with lib.licenses; [ mit ];
  };
}
