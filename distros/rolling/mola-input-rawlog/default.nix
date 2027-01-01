
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mola-kernel, mrpt-maps, mrpt-obs }:
buildRosPackage {
  pname = "ros-rolling-mola-input-rawlog";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/rolling/mola_input_rawlog/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "31efe596bf8582f34c0695891651ce22b549cc58bde20a5b7253dc01746bbcab";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  checkInputs = [ mrpt-maps ];
  propagatedBuildInputs = [ mola-kernel mrpt-obs ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "Offline RawDataSource from MRPT rawlog datasets";
    license = with lib.licenses; [ gpl3Only ];
  };
}
