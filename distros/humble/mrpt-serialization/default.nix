
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-containers, mrpt-rtti, python3, python3Packages }:
buildRosPackage {
  pname = "ros-humble-mrpt-serialization";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/humble/mrpt_serialization/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "edd022841c210e2dfaa563bf24ffb8bd6a15785a276e87114eb2ea68a06087b1";
  };

  buildType = "cmake";
  buildInputs = [ cmake python3 python3Packages.pybind11 ];
  propagatedBuildInputs = [ mrpt-common mrpt-containers mrpt-rtti ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The MRPT C++ library mrpt_serialization";
    license = with lib.licenses; [ bsd3 ];
  };
}
