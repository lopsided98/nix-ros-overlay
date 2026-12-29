
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, ament-lint-auto, example-interfaces, image-transport, qt6, rcl, rcl-action, rclcpp, rclcpp-action, rmw, ros-babel-fish, ros-babel-fish-test-msgs, std-msgs, std-srvs, tf2-ros, yaml-cpp }:
buildRosPackage {
  pname = "ros-rolling-qml6-ros2-plugin";
  version = "5.26.120-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/qml6_ros2_plugin-release/archive/release/rolling/qml6_ros2_plugin/5.26.120-1.tar.gz";
    name = "5.26.120-1.tar.gz";
    sha256 = "f7cf36bb8145dfcab2fb11f36999c944470338d25fbd2dd58f64624b742e0736";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto example-interfaces qt6.qtdeclarative rclcpp-action ros-babel-fish-test-msgs std-msgs std-srvs ];
  propagatedBuildInputs = [ ament-index-cpp image-transport qt6.qtbase qt6.qtdeclarative qt6.qtmultimedia rcl rcl-action rclcpp rmw ros-babel-fish tf2-ros yaml-cpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp image-transport rcl rcl-action rclcpp rmw ros-babel-fish tf2-ros ];

  meta = {
    description = "A QML plugin for ROS.
    Enables full communication with ROS from QML.";
    license = with lib.licenses; [ mit ];
  };
}
