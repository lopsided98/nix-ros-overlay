
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-index-python, ament-lint-auto, ament-lint-common, joint-state-broadcaster, joint-state-publisher-gui, launch, launch-ros, parallel-gripper-controller, python3Packages, robot-state-publisher, robotiq-controllers, ros2-control, rviz2, urdf, xacro }:
buildRosPackage {
  pname = "ros-rolling-robotiq-description";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/rolling/robotiq_description/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "c01aaa720bbea86ba0d2978a02576af19ba41050eec187b4cf05489d5ab4cc5d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ament-index-python ament-lint-auto ament-lint-common python3Packages.numpy python3Packages.pytest python3Packages.pyyaml python3Packages.scipy xacro ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ joint-state-broadcaster joint-state-publisher-gui launch launch-ros parallel-gripper-controller robot-state-publisher robotiq-controllers ros2-control rviz2 urdf xacro ];

  meta = {
    description = "URDF and xacro description package for the Robotiq gripper.";
    license = with lib.licenses; [ bsd3 ];
  };
}
