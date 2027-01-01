
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common }:
buildRosPackage {
  pname = "ros-rolling-swri-dbw-interface";
  version = "4.0.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/marti_common-release/archive/release/rolling/swri_dbw_interface/4.0.0-1.tar.gz";
    name = "4.0.0-1.tar.gz";
    sha256 = "c09d5edfdbb50a3bcfcd0902c91015884efed9f74913febe987d1cb0fa577c73";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Documentation and shared state constants defining common interface
    conventions for drive-by-wire systems.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
