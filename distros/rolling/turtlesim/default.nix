
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-cpp, ament-lint-auto, ament-lint-common, geometry-msgs, launch, launch-ros, qt6, rcl-interfaces, rclcpp, rclcpp-action, std-srvs, turtlesim-msgs }:
buildRosPackage {
  pname = "ros-rolling-turtlesim";
  version = "1.11.5-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros_tutorials-release/archive/release/rolling/turtlesim/1.11.5-1.tar.gz";
    name = "1.11.5-1.tar.gz";
    sha256 = "b363d8f8485f80fd86d9247dff9d865b9ba3f38bdbab153bc48e8d875dc6798e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-index-cpp geometry-msgs qt6.qtbase rcl-interfaces rclcpp rclcpp-action std-srvs turtlesim-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-cpp geometry-msgs launch launch-ros rcl-interfaces rclcpp rclcpp-action std-srvs turtlesim-msgs ];

  meta = {
    description = "turtlesim is a tool made for teaching ROS and ROS packages.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
