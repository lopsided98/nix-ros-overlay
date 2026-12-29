
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ds-dbw-can, ds-dbw-joystick-demo, ds-dbw-msgs }:
buildRosPackage {
  pname = "ros-lyrical-ds-dbw";
  version = "2.4.4-r1";

  src = fetchurl {
    url = "https://github.com/DataspeedInc-release/dbw_ros-release/archive/release/lyrical/ds_dbw/2.4.4-1.tar.gz";
    name = "2.4.4-1.tar.gz";
    sha256 = "8fb5acbcce709190ea55e7d9864010e576b72d346ef5f210445f4bcd649b73d8";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ds-dbw-can ds-dbw-joystick-demo ds-dbw-msgs ];

  meta = {
    description = "Interface to the Dataspeed Inc. Drive-By-Wire kits";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
