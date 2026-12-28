
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-ros-core, builtin-interfaces, eigen, eigen3-cmake-module, geometry-msgs, orocos-kdl, rclcpp, tf2, tf2-kdl-py, tf2-ros }:
buildRosPackage {
  pname = "ros-rolling-tf2-kdl";
  version = "0.48.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/geometry2-release/archive/release/rolling/tf2_kdl/0.48.0-1.tar.gz";
    name = "0.48.0-1.tar.gz";
    sha256 = "f9a6e894da9f9ad26542041cee371fb58aae00bd8370017b1bc213c379b92dec";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake eigen eigen3-cmake-module ];
  checkInputs = [ ament-cmake-gtest ament-cmake-ros-core rclcpp ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs orocos-kdl tf2 tf2-ros ];
  nativeBuildInputs = [ ament-cmake eigen3-cmake-module ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs tf2 tf2-kdl-py tf2-ros ];

  meta = {
    description = "KDL binding for tf2";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
