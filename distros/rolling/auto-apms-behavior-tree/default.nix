
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-copyright, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-python, ament-index-cpp, ament-index-python, auto-apms-behavior-tree-core, auto-apms-interfaces, auto-apms-util, composition-interfaces, generate-parameter-library, geometry-msgs, lifecycle-msgs, rcl-interfaces, rclcpp, rclcpp-action, rclcpp-components, rclpy, ros2cli, ros2param, std-srvs, tf2-geometry-msgs }:
buildRosPackage {
  pname = "ros-rolling-auto-apms-behavior-tree";
  version = "1.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoapms-release/archive/release/rolling/auto_apms_behavior_tree/1.8.0-1.tar.gz";
    name = "1.8.0-1.tar.gz";
    sha256 = "5e2deb9eec46d8209bbb48dd8593e7435352c1129431e0d9928c8e31eb282fce";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-copyright ament-cmake-gtest ament-cmake-pytest ];
  propagatedBuildInputs = [ ament-index-cpp ament-index-python auto-apms-behavior-tree-core auto-apms-interfaces auto-apms-util composition-interfaces generate-parameter-library geometry-msgs lifecycle-msgs rcl-interfaces rclcpp rclcpp-action rclcpp-components std-srvs tf2-geometry-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ ament-index-cpp ament-index-python auto-apms-behavior-tree-core auto-apms-interfaces auto-apms-util composition-interfaces generate-parameter-library geometry-msgs lifecycle-msgs rcl-interfaces rclcpp rclcpp-action rclcpp-components rclpy ros2cli ros2param std-srvs tf2-geometry-msgs ];

  meta = {
    description = "Standard AutoAPMS behavior tree nodes and deployment tools";
    license = with lib.licenses; [ asl20 ];
  };
}
