
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-gtest, ament-lint-auto, ament-lint-common, diagnostic-msgs, nlohmann_json, rclcpp, ros2-medkit-cmake, ros2-medkit-gateway }:
buildRosPackage {
  pname = "ros-humble-ros2-medkit-graph-provider";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/humble/ros2_medkit_graph_provider/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "510d0ea34a9ec9391f65683f8fee665e881b0563758b2e61113f34746cd6620d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-medkit-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ diagnostic-msgs nlohmann_json rclcpp ros2-medkit-gateway ];
  nativeBuildInputs = [ ament-cmake ros2-medkit-cmake ];
  passthru.rosExecDepends = [ diagnostic-msgs rclcpp ros2-medkit-gateway ];

  meta = {
    description = "Graph provider plugin for ros2_medkit gateway";
    license = with lib.licenses; [ asl20 ];
  };
}
