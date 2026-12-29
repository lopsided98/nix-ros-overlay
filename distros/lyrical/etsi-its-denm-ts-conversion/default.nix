
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-denm-ts-coding, etsi-its-denm-ts-msgs, etsi-its-primitives-conversion }:
buildRosPackage {
  pname = "ros-lyrical-etsi-its-denm-ts-conversion";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/lyrical/etsi_its_denm_ts_conversion/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "8f8c019c1dce2ec5be7fc797ee501849cb0a4d50d754491e06ed81f783c1ed7c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ etsi-its-denm-ts-coding etsi-its-denm-ts-msgs etsi-its-primitives-conversion ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ etsi-its-denm-ts-coding etsi-its-denm-ts-msgs etsi-its-primitives-conversion ];

  meta = {
    description = "Conversion functions for converting ROS messages to and from ASN.1-encoded ETSI ITS DENMs (TS)";
    license = with lib.licenses; [ mit ];
  };
}
