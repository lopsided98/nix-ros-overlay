
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-lint-auto, ament-lint-common, husarion-ugv-msgs, nlohmann_json, rclcpp, ros2-medkit-cmake, ros2-medkit-fault-reporter, ros2-medkit-gateway, ros2-medkit-msgs, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-ros2-medkit-husarion-ugv";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/jazzy/ros2_medkit_husarion_ugv/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "3e1c901170548bc885a875aaf3a05e2e30579d100f813257b3cf88883937abb2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-medkit-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ husarion-ugv-msgs nlohmann_json rclcpp ros2-medkit-fault-reporter ros2-medkit-gateway ros2-medkit-msgs sensor-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake ros2-medkit-cmake ];
  passthru.rosExecDepends = [ husarion-ugv-msgs rclcpp ros2-medkit-fault-reporter ros2-medkit-gateway ros2-medkit-msgs sensor-msgs std-msgs ];

  meta = {
    description = "Gateway plugin for ros2_medkit that shows a Husarion UGV (Panther, Lynx) as SOVD components with data and faults";
    license = with lib.licenses; [ asl20 ];
  };
}
