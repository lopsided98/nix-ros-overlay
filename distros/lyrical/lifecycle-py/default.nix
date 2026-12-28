
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-mypy, ament-pep257, ament-xmllint, example-interfaces, launch, launch-ros, launch-testing-ros, lifecycle, lifecycle-msgs, rclpy, ros-testing }:
buildRosPackage {
  pname = "ros-lyrical-lifecycle-py";
  version = "0.37.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/demos-release/archive/release/lyrical/lifecycle_py/0.37.11-1.tar.gz";
    name = "0.37.11-1.tar.gz";
    sha256 = "28df57453a9ce249e4222b9c5eefa089c239750a1f3476a3a15fb8034f7b4b58";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-mypy ament-pep257 ament-xmllint launch-testing-ros ros-testing ];
  passthru.rosExecDepends = [ example-interfaces launch launch-ros lifecycle lifecycle-msgs rclpy ];

  meta = {
    description = "Package containing demos for rclpy lifecycle implementation";
    license = with lib.licenses; [ asl20 ];
  };
}
