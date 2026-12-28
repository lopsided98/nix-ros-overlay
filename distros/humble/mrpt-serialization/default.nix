
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-containers, mrpt-rtti, python3, python3Packages }:
buildRosPackage {
  pname = "ros-humble-mrpt-serialization";
  version = "3.8.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/humble/mrpt_serialization/3.8.1-1.tar.gz";
    name = "3.8.1-1.tar.gz";
    sha256 = "8c061efa8d48dcdd98645d0e379f85b82b10804fc1f36705f8d89deb2fb43f92";
  };

  buildType = "cmake";
  buildInputs = [ cmake python3 python3Packages.pybind11 ];
  propagatedBuildInputs = [ mrpt-common mrpt-containers mrpt-rtti ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ mrpt-common mrpt-containers mrpt-rtti ];

  meta = {
    description = "The MRPT C++ library mrpt_serialization";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
