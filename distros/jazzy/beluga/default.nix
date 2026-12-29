
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ceres-solver, clang, cmake, eigen, fmt, gbenchmark, gtest, hdf5, nanoflann, onetbb, range-v3, sophus }:
buildRosPackage {
  pname = "ros-jazzy-beluga";
  version = "2.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/beluga-release/archive/release/jazzy/beluga/2.2.0-1.tar.gz";
    name = "2.2.0-1.tar.gz";
    sha256 = "a1a5b239c53c5c256c7976d1e5198bbda8cf21393be1cb36e1c789f6880539a3";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  checkInputs = [ clang gbenchmark gtest ];
  propagatedBuildInputs = [ ceres-solver eigen fmt hdf5 nanoflann onetbb range-v3 sophus ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ sophus ];

  meta = {
    description = "A generic MCL library for ROS2.";
    license = with lib.licenses; [ asl20 ];
  };
}
