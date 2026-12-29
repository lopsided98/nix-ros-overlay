
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-containers, python3, python3Packages }:
buildRosPackage {
  pname = "ros-humble-mrpt-system";
  version = "3.8.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/humble/mrpt_system/3.8.1-1.tar.gz";
    name = "3.8.1-1.tar.gz";
    sha256 = "af4d9729aefdf75d38840c9457c0eee8a13bcac5f8a63ddbf9c34da4f51260fa";
  };

  buildType = "cmake";
  buildInputs = [ cmake python3 python3Packages.pybind11 ];
  propagatedBuildInputs = [ mrpt-common mrpt-containers ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ mrpt-common mrpt-containers ];

  meta = {
    description = "The MRPT C++ library mrpt_system";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
