
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, eidos-msgs, eigen, geometry-msgs, gtsam, nav-msgs, pluginlib, rclcpp, rclcpp-lifecycle, sensor-msgs, tf2, tf2-geometry-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-jazzy-eidos-transform";
  version = "0.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/wato_monorepo-release/archive/release/jazzy/eidos_transform/0.1.0-1.tar.gz";
    name = "0.1.0-1.tar.gz";
    sha256 = "5a47f887d330a3b9b487602fd2ce23cae28958c47787798c8e2fb41460257410";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ eidos-msgs eigen geometry-msgs gtsam nav-msgs pluginlib rclcpp rclcpp-lifecycle sensor-msgs tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ eidos-msgs geometry-msgs gtsam nav-msgs pluginlib rclcpp rclcpp-lifecycle sensor-msgs tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "EKF-based multi-source odometry fusion and TF broadcasting for eidos";
    license = with lib.licenses; [ asl20 ];
  };
}
