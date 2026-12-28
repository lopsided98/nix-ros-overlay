
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-ros, ament-index-cpp, ament-lint-auto, ament-lint-common, backward-ros, bond, bondcpp, builtin-interfaces, geometry-msgs, lifecycle-msgs, map-msgs, nav-msgs, nav2-common, nav2-msgs, pluginlib, rcl-interfaces, rclcpp, rclcpp-action, rclcpp-lifecycle, sensor-msgs, std-msgs, std-srvs, test-msgs, tf2, tf2-geometry-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-nav2-ros-common";
  version = "1.5.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/navigation2-release/archive/release/lyrical/nav2_ros_common/1.5.4-1.tar.gz";
    name = "1.5.4-1.tar.gz";
    sha256 = "f94ae69033c0a59f4cb9f541c50e6e3f1420940c01b74d45981e37121f4ff7f6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake nav2-common ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-cmake-ros ament-lint-auto ament-lint-common std-srvs test-msgs ];
  propagatedBuildInputs = [ ament-index-cpp backward-ros bond bondcpp builtin-interfaces geometry-msgs lifecycle-msgs map-msgs nav-msgs nav2-msgs pluginlib rcl-interfaces rclcpp rclcpp-action rclcpp-lifecycle sensor-msgs std-msgs tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp backward-ros bond bondcpp builtin-interfaces geometry-msgs lifecycle-msgs map-msgs nav-msgs nav2-msgs pluginlib rcl-interfaces rclcpp rclcpp-action rclcpp-lifecycle sensor-msgs std-msgs tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "Nav2 utilities";
    license = with lib.licenses; [ asl20 ];
  };
}
