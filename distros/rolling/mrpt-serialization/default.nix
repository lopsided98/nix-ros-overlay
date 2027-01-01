
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-containers, mrpt-rtti, python3, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-mrpt-serialization";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/rolling/mrpt_serialization/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "e6dc98cc8ba9cb267b686044bb9573a9d2ad42a31ed361fa96c46933a2eaed8f";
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
