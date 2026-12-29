
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-index-python, depthai-ros-msgs, geometry-msgs, launch, launch-ros, python3Packages, rclpy, robot-state-publisher, rviz2, sensor-msgs, visualization-msgs, xacro }:
buildRosPackage {
  pname = "ros-lyrical-depthai-descriptions";
  version = "3.5.0-r1";

  src = fetchurl {
    url = "https://github.com/luxonis/depthai-ros-release/archive/release/lyrical/depthai_descriptions/3.5.0-1.tar.gz";
    name = "3.5.0-1.tar.gz";
    sha256 = "a83c95209a36e7773c288468915b7fac14432dab50f0a1d9ce673c90c045820e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-pytest ];
  propagatedBuildInputs = [ python3Packages.pyyaml ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-python depthai-ros-msgs geometry-msgs launch launch-ros rclpy robot-state-publisher rviz2 sensor-msgs visualization-msgs xacro ];

  meta = {
    description = "The depthai_descriptions package";
    license = with lib.licenses; [ mit ];
  };
}
