
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-index-python, depthai-ros-msgs-v3, geometry-msgs, launch, launch-ros, python3Packages, rclpy, robot-state-publisher, rviz2, sensor-msgs, visualization-msgs, xacro }:
buildRosPackage {
  pname = "ros-jazzy-depthai-descriptions-v3";
  version = "3.5.0-r1";

  src = fetchurl {
    url = "https://github.com/luxonis/depthai-ros-v3-release/archive/release/jazzy/depthai_descriptions_v3/3.5.0-1.tar.gz";
    name = "3.5.0-1.tar.gz";
    sha256 = "9e930e76f8d0e372d329474eb5dc04da5c81e3195a3e47a6d400a1ad23605178";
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
