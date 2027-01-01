
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, ament-xmllint, builtin-interfaces, geometry-msgs, python3Packages, rclpy, rmw-test-fixture-implementation, tf2-geometry-msgs, tf2-ros-py }:
buildRosPackage {
  pname = "ros-rolling-tf2-kdl-py";
  version = "0.48.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/geometry2-release/archive/release/rolling/tf2_kdl_py/0.48.1-1.tar.gz";
    name = "0.48.1-1.tar.gz";
    sha256 = "c22563a55771146a9a10b5cacad9ca970c5c27ffcc5a8b509eadfba8f0199e15";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest python3Packages.pytest-timeout rclpy rmw-test-fixture-implementation tf2-geometry-msgs ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs python3Packages.pykdl tf2-ros-py ];

  meta = {
    description = "PyKDL bindings for tf2";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
