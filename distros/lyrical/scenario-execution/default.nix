
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, py-trees, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-scenario-execution";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/scenario_execution-release/archive/release/lyrical/scenario_execution/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "64bea85455a5d68a2c85b2384db7568af6617948b860f6e9fc7c8dbee0e1be07";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.antlr4-python3-runtime python3Packages.pyyaml ];
  passthru.rosExecDepends = [ py-trees ];

  meta = {
    description = "Scenario Execution";
    license = with lib.licenses; [ asl20 ];
  };
}
