
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-lint, python3Packages }:
buildRosPackage {
  pname = "ros-humble-ament-flake8";
  version = "0.12.16-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/humble/ament_flake8/0.12.16-1.tar.gz";
    name = "0.12.16-1.tar.gz";
    sha256 = "f9b0473c0bdc20936b54eb347a30cca753e9372993f98744602012dc2a6703be";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.flake8 ];
  passthru.rosExecDepends = [ ament-lint ];

  meta = {
    description = "The ability to check code for style and syntax conventions with flake8.";
    license = with lib.licenses; [ asl20 ];
  };
}
