
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3, python3Packages }:
buildRosPackage {
  pname = "ros-humble-generate-parameter-library-py";
  version = "0.7.8-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/generate_parameter_library-release/archive/release/humble/generate_parameter_library_py/0.7.8-1.tar.gz";
    name = "0.7.8-1.tar.gz";
    sha256 = "eab1a9a7d84246dfc5ef49198381eab2df62247502d9c4c878ec94c3c968b9c9";
  };

  buildType = "ament_python";
  checkInputs = [ python3Packages.packaging python3Packages.pytest ];
  propagatedBuildInputs = [ python3 python3Packages.jinja2 python3Packages.pyyaml python3Packages.typeguard ];

  meta = {
    description = "Python to generate ROS parameter library.";
    license = with lib.licenses; [ bsd3 ];
  };
}
