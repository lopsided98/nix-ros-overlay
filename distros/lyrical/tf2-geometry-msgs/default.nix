
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-lint-auto, ament-lint-common, geometry-msgs, orocos-kdl, python3Packages, rclcpp, tf2, tf2-ros, tf2-ros-py }:
buildRosPackage {
  pname = "ros-lyrical-tf2-geometry-msgs";
  version = "0.45.13-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/geometry2-release/archive/release/lyrical/tf2_geometry_msgs/0.45.13-1.tar.gz";
    name = "0.45.13-1.tar.gz";
    sha256 = "6b1e60ea6e8d01f96bf01eed3b76c94ba102e3cba6158f9523cf951c2929d295";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common rclcpp ];
  propagatedBuildInputs = [ geometry-msgs orocos-kdl python3Packages.numpy tf2 tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ geometry-msgs tf2 tf2-ros tf2-ros-py ];

  meta = {
    description = "tf2_geometry_msgs";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
