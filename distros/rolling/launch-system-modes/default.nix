
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, launch, launch-ros, lifecycle-msgs, python3Packages, rclpy, system-modes-msgs }:
buildRosPackage {
  pname = "ros-rolling-launch-system-modes";
  version = "0.11.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/system_modes-release/archive/release/rolling/launch_system_modes/0.11.1-1.tar.gz";
    name = "0.11.1-1.tar.gz";
    sha256 = "a2ac956331887f1e64fd0cdaa8b50153fb5d3184aeee9a8ac93e02d1db2cf157";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ ament-index-python launch launch-ros lifecycle-msgs python3Packages.pyyaml rclpy system-modes-msgs ];

  meta = {
    description = "System modes specific extensions to the launch tool, i.e. launch actions, events, and event
    handlers for system modes.";
    license = with lib.licenses; [ asl20 ];
  };
}
