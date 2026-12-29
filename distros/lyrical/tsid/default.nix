
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, boost, cmake, doxygen, eigenpy, eiquadprog, git, graphviz, jrl-cmakemodules, pinocchio }:
buildRosPackage {
  pname = "ros-lyrical-tsid";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tsid-release/archive/release/lyrical/tsid/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "825638df56c0c527559c3be32217578e0af9dbdcadf09acbf011b7157f9b6a66";
  };

  buildType = "cmake";
  buildInputs = [ cmake doxygen git jrl-cmakemodules ];
  propagatedBuildInputs = [ boost eigenpy eiquadprog graphviz pinocchio ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ ament-cmake eigenpy eiquadprog pinocchio ];

  meta = {
    description = "Efficient Task Space Inverse Dynamics (TSID) based on Pinocchio";
    license = with lib.licenses; [ bsd2 ];
  };
}
