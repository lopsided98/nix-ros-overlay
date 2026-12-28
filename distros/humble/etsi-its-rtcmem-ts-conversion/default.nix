
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-primitives-conversion, etsi-its-rtcmem-ts-coding, etsi-its-rtcmem-ts-msgs }:
buildRosPackage {
  pname = "ros-humble-etsi-its-rtcmem-ts-conversion";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/humble/etsi_its_rtcmem_ts_conversion/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "5e5813a6ee8e1df66afb2a75b3bf687b880e5984feec6d10e6a09ef5b8765ca8";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ etsi-its-primitives-conversion etsi-its-rtcmem-ts-coding etsi-its-rtcmem-ts-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ etsi-its-primitives-conversion etsi-its-rtcmem-ts-coding etsi-its-rtcmem-ts-msgs ];

  meta = {
    description = "Conversion functions for converting ROS messages to and from ASN.1-encoded ETSI ITS RTCMEMs (TS)";
    license = with lib.licenses; [ mit ];
  };
}
