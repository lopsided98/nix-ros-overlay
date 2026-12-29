
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-lint, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-ament-flake8";
  version = "0.22.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/rolling/ament_flake8/0.22.1-1.tar.gz";
    name = "0.22.1-1.tar.gz";
    sha256 = "7cf721d63ff615fb103aca2aa7ddece5b2c367c007e1ddba8b9e0ff2ef31a1b3";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.flake8 python3Packages.flake8-blind-except python3Packages.flake8-class-newline python3Packages.flake8-deprecated python3Packages.flake8-import-order ];
  passthru.rosExecDepends = [ ament-lint ];

  meta = {
    description = "The ability to check code for style and syntax conventions with flake8.";
    license = with lib.licenses; [ asl20 ];
  };
}
