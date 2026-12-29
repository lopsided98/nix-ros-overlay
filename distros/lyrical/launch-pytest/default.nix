
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, launch, launch-testing, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-launch-pytest";
  version = "3.9.10-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/launch-release/archive/release/lyrical/launch_pytest/3.9.10-1.tar.gz";
    name = "3.9.10-1.tar.gz";
    sha256 = "f857c1bd7c2065a6ec44cf9ac94dcdb9b7df4671780810300571d5fd40629e66";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint ];
  propagatedBuildInputs = [ python3Packages.osrf-pycommon python3Packages.pytest ];
  passthru.rosExecDepends = [ ament-index-python launch launch-testing ];

  meta = {
    description = "A package to create tests which involve launch files and multiple processes.";
    license = with lib.licenses; [ asl20 ];
  };
}
