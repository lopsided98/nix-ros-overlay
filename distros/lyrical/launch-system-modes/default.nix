
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, launch, launch-ros, lifecycle-msgs, python3Packages, rclpy, system-modes-msgs }:
buildRosPackage {
  pname = "ros-lyrical-launch-system-modes";
  version = "0.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/system_modes-release/archive/release/lyrical/launch_system_modes/0.10.0-1.tar.gz";
    name = "0.10.0-1.tar.gz";
    sha256 = "46b4cd10f071744aafbeac97f12fda22a4a3717d79467ab7f9001004ef0a3992";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ ament-index-python launch launch-ros lifecycle-msgs python3Packages.pyyaml rclpy system-modes-msgs ];
  passthru.rosExecDepends = [ ament-index-python launch launch-ros lifecycle-msgs rclpy system-modes-msgs ];

  meta = {
    description = "System modes specific extensions to the launch tool, i.e. launch actions, events, and event
    handlers for system modes.";
    license = with lib.licenses; [ asl20 ];
  };
}
