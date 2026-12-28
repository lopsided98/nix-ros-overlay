
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-flake8, ament-lint, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-ament-pep257";
  version = "0.20.7-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/lyrical/ament_pep257/0.20.7-1.tar.gz";
    name = "0.20.7-1.tar.gz";
    sha256 = "7075a42349577be30a541d967fb4dd4571828d9c4acd524db462d28605ade3a9";
  };

  buildType = "ament_python";
  checkInputs = [ ament-flake8 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.pydocstyle ];
  passthru.rosExecDepends = [ ament-lint ];

  meta = {
    description = "The ability to check code against the docstring style conventions in
    PEP 257 and generate xUnit test result files.";
    license = with lib.licenses; [ asl20 mit ];
  };
}
