
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-index-python, generate-parameter-library-runtime-py, python3, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-generate-parameter-library-py";
  version = "1.5.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/generate_parameter_library-release/archive/release/lyrical/generate_parameter_library_py/1.5.0-1.tar.gz";
    name = "1.5.0-1.tar.gz";
    sha256 = "22fdb2ef70d9e39e2d956f76af52682c1ccaa54a7d3c14165f0807d61e27f4ed";
  };

  buildType = "ament_python";
  checkInputs = [ ament-index-python generate-parameter-library-runtime-py python3Packages.packaging python3Packages.pytest ];
  propagatedBuildInputs = [ python3 python3Packages.jinja2 python3Packages.pyyaml python3Packages.typeguard ];
  passthru.rosExecDepends = [ generate-parameter-library-runtime-py ];

  meta = {
    description = "Python to generate ROS parameter library.";
    license = with lib.licenses; [ bsd3 ];
  };
}
