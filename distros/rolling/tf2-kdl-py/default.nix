
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, ament-xmllint, builtin-interfaces, geometry-msgs, python3Packages, rclpy, rmw-test-fixture-implementation, tf2-geometry-msgs, tf2-ros-py }:
buildRosPackage {
  pname = "ros-rolling-tf2-kdl-py";
  version = "0.48.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/geometry2-release/archive/release/rolling/tf2_kdl_py/0.48.0-1.tar.gz";
    name = "0.48.0-1.tar.gz";
    sha256 = "d65f776297bfa3456b37c056063695e3b5c13df7c36fb4be36dfcbbf3ad9f63d";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest python3Packages.pytest-timeout rclpy rmw-test-fixture-implementation tf2-geometry-msgs ];
  propagatedBuildInputs = [ python3Packages.pykdl ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs tf2-ros-py ];

  meta = {
    description = "PyKDL bindings for tf2";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
