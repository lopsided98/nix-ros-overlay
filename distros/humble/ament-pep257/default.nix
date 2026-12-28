
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-flake8, ament-lint, python3Packages }:
buildRosPackage {
  pname = "ros-humble-ament-pep257";
  version = "0.12.16-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/humble/ament_pep257/0.12.16-1.tar.gz";
    name = "0.12.16-1.tar.gz";
    sha256 = "810e1e972609b8bcd28e500130bdcbc9833e94811ca17dc0f1bc30f54b6dec01";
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
