
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, common-interfaces, python3Packages, rclpy, tf2-kdl }:
buildRosPackage {
  pname = "ros-humble-massrobotics-amr-sender";
  version = "2.0.2-r1";

  src = fetchurl {
    url = "https://github.com/inorbit-ai/ros_amr_interop-release/archive/release/humble/massrobotics_amr_sender/2.0.2-1.tar.gz";
    name = "2.0.2-1.tar.gz";
    sha256 = "c8b340dd76e3f4f0f686ad52b13dee42eb225644b29e18d641b0afc5b916f881";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 common-interfaces python3Packages.jsonschema python3Packages.mock python3Packages.pytest python3Packages.pytest-mock python3Packages.pyyaml ];
  propagatedBuildInputs = [ python3Packages.pykdl python3Packages.websockets ];
  passthru.rosExecDepends = [ rclpy tf2-kdl ];

  meta = {
    description = "MassRobotics AMR Interop Sender";
    license = with lib.licenses; [ bsd3 ];
  };
}
