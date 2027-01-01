
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, mrpt-common, mrpt-config, mrpt-math, mrpt-random, python3, python3Packages }:
buildRosPackage {
  pname = "ros-jazzy-mrpt-bayes";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/jazzy/mrpt_bayes/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "48ab4dd04c91843f6e9b1f1153069dc9d13c153524f6934df93fa8b1692bb665";
  };

  buildType = "cmake";
  buildInputs = [ cmake eigen python3 python3Packages.pybind11 ];
  propagatedBuildInputs = [ mrpt-common mrpt-config mrpt-math mrpt-random ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The MRPT C++ library mrpt_bayes";
    license = with lib.licenses; [ bsd3 ];
  };
}
