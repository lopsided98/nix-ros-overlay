
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common }:
buildRosPackage {
  pname = "ros-lyrical-swri-serial-util";
  version = "4.0.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/marti_common-release/archive/release/lyrical/swri_serial_util/4.0.0-1.tar.gz";
    name = "4.0.0-1.tar.gz";
    sha256 = "35474081085fa00287b2c40d5ba0435a0949c0b11cef8b6d73aec609134e9798";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "C++ utilities for serial communication.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
