
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-flake8, ament-lint, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-ament-pep257";
  version = "0.22.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/rolling/ament_pep257/0.22.1-1.tar.gz";
    name = "0.22.1-1.tar.gz";
    sha256 = "58f3c05fc29cc3ce3c468a407abf2372f51a9f750f15e276d607620f45032ab6";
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
