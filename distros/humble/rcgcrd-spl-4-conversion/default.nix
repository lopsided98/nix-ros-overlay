
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, python3Packages, rcgcrd-spl-4 }:
buildRosPackage {
  pname = "ros-humble-rcgcrd-spl-4-conversion";
  version = "2.2.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/game_controller_spl-release/archive/release/humble/rcgcrd_spl_4_conversion/2.2.0-2.tar.gz";
    name = "2.2.0-2.tar.gz";
    sha256 = "0dc55f7baa1da45e999decd6b174dc564837eec7a57888c296765a72caf295fd";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.construct ];
  passthru.rosExecDepends = [ rcgcrd-spl-4 ];

  meta = {
    description = "Converts RoboCup SPL GameController Return Data V4 between ROS msg and UDP raw bytes";
    license = with lib.licenses; [ asl20 ];
  };
}
