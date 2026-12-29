
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-lint-auto, ament-lint-common, rclcpp, sensor-msgs, std-msgs, wuji-msgs, wuji-sdk-vendor }:
buildRosPackage {
  pname = "ros-lyrical-wuji-glove-driver";
  version = "2026.12.7-r1";

  src = fetchurl {
    url = "https://github.com/wuji-technology/wuji-ros2-release/archive/release/lyrical/wuji_glove_driver/2026.12.7-1.tar.gz";
    name = "2026.12.7-1.tar.gz";
    sha256 = "0295209114c16ef46ad9c7d065a408a58b2438a2871a09a12693880557c6f7fe";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ rclcpp sensor-msgs std-msgs wuji-msgs wuji-sdk-vendor ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rclcpp sensor-msgs std-msgs wuji-msgs wuji-sdk-vendor ];

  meta = {
    description = "ROS 2 driver for Wuji Glove.";
    license = with lib.licenses; [ mit ];
  };
}
