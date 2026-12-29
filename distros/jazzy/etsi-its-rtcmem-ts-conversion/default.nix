
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-primitives-conversion, etsi-its-rtcmem-ts-coding, etsi-its-rtcmem-ts-msgs }:
buildRosPackage {
  pname = "ros-jazzy-etsi-its-rtcmem-ts-conversion";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/jazzy/etsi_its_rtcmem_ts_conversion/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "77a42939635f0af28cc38516f232952fe989a43055e3c543addbd4889651bc1f";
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
