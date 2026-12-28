
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-index-python, depthai-ros-msgs-v3, geometry-msgs, launch, launch-ros, python3Packages, rclpy, robot-state-publisher, rviz2, sensor-msgs, visualization-msgs, xacro }:
buildRosPackage {
  pname = "ros-humble-depthai-descriptions-v3";
  version = "3.5.0-r1";

  src = fetchurl {
    url = "https://github.com/luxonis/depthai-ros-v3-release/archive/release/humble/depthai_descriptions_v3/3.5.0-1.tar.gz";
    name = "3.5.0-1.tar.gz";
    sha256 = "c53b5eb4aba6a06d2d266397e1253f83ec73f32aa10275fd3bbc4983c7ae399f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-pytest ];
  propagatedBuildInputs = [ python3Packages.pyyaml ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-python depthai-ros-msgs-v3 geometry-msgs launch launch-ros rclpy robot-state-publisher rviz2 sensor-msgs visualization-msgs xacro ];

  meta = {
    description = "The depthai_descriptions_v3 package";
    license = with lib.licenses; [ mit ];
  };
}
