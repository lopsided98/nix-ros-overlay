
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake }:
buildRosPackage {
  pname = "ros-humble-etsi-its-ivim-ts-coding";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/humble/etsi_its_ivim_ts_coding/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "58018fce3f3c102ff08c05b0a2946cff48ff310f33ccd4adbbb99fd5cc85409b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "C++ compatible C source code for ETSI ITS IVIMs generated from ASN.1 using asn1c";
    license = with lib.licenses; [ mit ];
  };
}
