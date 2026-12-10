
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3Packages, rclpy, tobas-msgs }:
buildRosPackage {
  pname = "ros-jazzy-tobas-examples-py";
  version = "2.16.10-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_examples_py/2.16.10-2.tar.gz";
    name = "2.16.10-2.tar.gz";
    sha256 = "c9ba4e5645e8e154279559b6e75c6c886d016709af6f094d81c2c9c3b0f85adb";
  };

  buildType = "ament_python";
  checkInputs = [ python3Packages.pytest ];
  propagatedBuildInputs = [ rclpy tobas-msgs ];

  meta = {
    description = "Package containing example user scripts.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
