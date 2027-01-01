
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mola-kernel, mrpt-maps, mrpt-obs }:
buildRosPackage {
  pname = "ros-lyrical-mola-input-rawlog";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/lyrical/mola_input_rawlog/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "060bc6808e2665c58273fc5d396feaa01902cba4b54ecc245f729bb0a94977d7";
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
