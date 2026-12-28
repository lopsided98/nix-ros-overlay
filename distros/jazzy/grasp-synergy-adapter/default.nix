
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-clang-format, ament-cmake-flake8, ament-cmake-gtest, ament-cmake-lint-cmake, ament-cmake-pytest, ament-cmake-xmllint, ament-index-python, ament-lint-auto, control-msgs, rcl-interfaces, rclcpp, rclcpp-action, rclpy, trajectory-msgs }:
buildRosPackage {
  pname = "ros-jazzy-grasp-synergy-adapter";
  version = "0.2.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/grasp_synergy_adapter-release/archive/release/jazzy/grasp_synergy_adapter/0.2.1-1.tar.gz";
    name = "0.2.1-1.tar.gz";
    sha256 = "7d0039147429af0b7de58ec7f0e44ab60b2bfc32c1ace053724218ab60eb5a4a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ action-msgs ament-cmake-clang-format ament-cmake-flake8 ament-cmake-gtest ament-cmake-lint-cmake ament-cmake-pytest ament-cmake-xmllint ament-index-python ament-lint-auto rclpy ];
  propagatedBuildInputs = [ control-msgs rcl-interfaces rclcpp rclcpp-action trajectory-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ control-msgs rcl-interfaces rclcpp rclcpp-action trajectory-msgs ];

  meta = {
    description = "Map low-dimensional grasp synergies to configurable multi-joint hand trajectories.";
    license = with lib.licenses; [ asl20 ];
  };
}
