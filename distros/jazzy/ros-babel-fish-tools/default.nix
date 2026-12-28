
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, example-interfaces, geometry-msgs, lz4, rclcpp, ros-babel-fish, ros-babel-fish-test-msgs, std-msgs, yaml-cpp-vendor, zstd }:
buildRosPackage {
  pname = "ros-jazzy-ros-babel-fish-tools";
  version = "2.26.110-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros_babel_fish-release/archive/release/jazzy/ros_babel_fish_tools/2.26.110-1.tar.gz";
    name = "2.26.110-1.tar.gz";
    sha256 = "f9f5fffbdace21bb1fafb53fedda19fb2a3eafb459503e9162916196993cfdd9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest example-interfaces geometry-msgs ros-babel-fish-test-msgs std-msgs ];
  propagatedBuildInputs = [ lz4 rclcpp ros-babel-fish yaml-cpp-vendor zstd ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rclcpp ros-babel-fish yaml-cpp-vendor ];

  meta = {
    description = "Tooling for ROS 2 built on ros_babel_fish.
    Provides header-only JSON and YAML serialization for dynamic messages and a CLI tool to echo topics.";
    license = with lib.licenses; [ mit ];
  };
}
