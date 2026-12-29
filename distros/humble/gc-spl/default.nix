
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, gc-spl-interfaces, python3Packages, rclpy }:
buildRosPackage {
  pname = "ros-humble-gc-spl";
  version = "2.2.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/game_controller_spl-release/archive/release/humble/gc_spl/2.2.0-2.tar.gz";
    name = "2.2.0-2.tar.gz";
    sha256 = "706e5b2536f8576c5f79e9de43aab02355502d8e907fedb5a4dc67730bb0cbe0";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.construct ];
  passthru.rosExecDepends = [ gc-spl-interfaces rclpy ];

  meta = {
    description = "GameController-Robot communication in RoboCup SPL";
    license = with lib.licenses; [ asl20 ];
  };
}
