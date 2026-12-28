
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-index-python, generate-parameter-library-runtime-py, python3, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-generate-parameter-library-py";
  version = "1.5.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/generate_parameter_library-release/archive/release/rolling/generate_parameter_library_py/1.5.0-2.tar.gz";
    name = "1.5.0-2.tar.gz";
    sha256 = "cfa92bc3cc1c100064a7b52014ff6f6833ff6a6d2a264df517ffad5f26c409a3";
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
