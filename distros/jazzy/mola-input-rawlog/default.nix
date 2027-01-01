
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mola-kernel, mrpt-maps, mrpt-obs }:
buildRosPackage {
  pname = "ros-jazzy-mola-input-rawlog";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/jazzy/mola_input_rawlog/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "b9dd9c0e4da27f71a25efe5cfaec9ea77988e8fe086510af09b7fb7e3c2415e2";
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
