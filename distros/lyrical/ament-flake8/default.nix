
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-lint, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-ament-flake8";
  version = "0.20.7-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/lyrical/ament_flake8/0.20.7-1.tar.gz";
    name = "0.20.7-1.tar.gz";
    sha256 = "7c7bd17648af82b62bfdfb73b601f21060d81bb7947f45114401e2436de4e159";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.flake8 python3Packages.flake8-blind-except python3Packages.flake8-class-newline python3Packages.flake8-deprecated python3Packages.flake8-import-order ];
  passthru.rosExecDepends = [ ament-lint ];

  meta = {
    description = "The ability to check code for style and syntax conventions with flake8.";
    license = with lib.licenses; [ asl20 ];
  };
}
