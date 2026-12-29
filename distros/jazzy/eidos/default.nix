
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, eidos-msgs, eigen, geometry-msgs, gtsam, nav-msgs, pcl, pcl-conversions, pluginlib, rclcpp, rclcpp-lifecycle, sensor-msgs, small-gicp-vendor, sqlite, tf2, tf2-geometry-msgs, tf2-ros, visualization-msgs }:
buildRosPackage {
  pname = "ros-jazzy-eidos";
  version = "0.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/wato_monorepo-release/archive/release/jazzy/eidos/0.1.0-1.tar.gz";
    name = "0.1.0-1.tar.gz";
    sha256 = "c9dba1b624a4e56c4ece79d851c57c134932c1b43648fcfca3867c17e80dbd19";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ eidos-msgs eigen geometry-msgs gtsam nav-msgs pcl pcl-conversions pluginlib rclcpp rclcpp-lifecycle sensor-msgs small-gicp-vendor sqlite tf2 tf2-geometry-msgs tf2-ros visualization-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ eidos-msgs geometry-msgs gtsam nav-msgs pcl-conversions pluginlib rclcpp rclcpp-lifecycle sensor-msgs small-gicp-vendor tf2 tf2-geometry-msgs tf2-ros visualization-msgs ];

  meta = {
    description = "Plugin-based LiDAR-Inertial-GNSS SLAM system (v2 architecture)";
    license = with lib.licenses; [ asl20 ];
  };
}
