
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, fsm-localisation, geometry-msgs, launch, launch-ros, launch-testing, launch-testing-ament-cmake, nav-msgs, pkg-config, python3Packages, rclcpp, rclpy, sensor-msgs, std-srvs, tf2, tf2-msgs, tf2-ros, yaml-cpp }:
buildRosPackage {
  pname = "ros-lyrical-cbgl-global-localisation";
  version = "1.0.1-r1";

  src = fetchurl {
    url = "https://github.com/cbgl/cbgl-release/archive/release/lyrical/cbgl_global_localisation/1.0.1-1.tar.gz";
    name = "1.0.1-1.tar.gz";
    sha256 = "04b9b1535ec644aedb4234d1bf0f711dbc33747995889d6b089f91b245590e1b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common launch launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rclpy tf2-msgs ];
  propagatedBuildInputs = [ fsm-localisation geometry-msgs nav-msgs pkg-config rclcpp sensor-msgs std-srvs tf2 tf2-ros yaml-cpp ];
  nativeBuildInputs = [ ament-cmake pkg-config ];
  passthru.rosExecDepends = [ fsm-localisation geometry-msgs nav-msgs rclcpp sensor-msgs std-srvs tf2 tf2-ros ];

  meta = {
    description = "Global localisation of a 2D lidar sensor in a 2D occupancy grid, under global uncertainty in position and orientation, from a single scan.";
    license = with lib.licenses; [ mit ];
  };
}
