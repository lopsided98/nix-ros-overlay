
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-cam-coding, etsi-its-cam-ts-coding, etsi-its-cpm-ts-coding, etsi-its-denm-coding, etsi-its-denm-ts-coding, etsi-its-ivim-ts-coding, etsi-its-mapem-ts-coding, etsi-its-rtcmem-ts-coding, etsi-its-spatem-ts-coding, etsi-its-vam-ts-coding }:
buildRosPackage {
  pname = "ros-jazzy-etsi-its-coding";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/jazzy/etsi_its_coding/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "acf97c9157059502da1b7934485d585988ebf59843f8492fdb5e059affae9669";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ etsi-its-cam-coding etsi-its-cam-ts-coding etsi-its-cpm-ts-coding etsi-its-denm-coding etsi-its-denm-ts-coding etsi-its-ivim-ts-coding etsi-its-mapem-ts-coding etsi-its-rtcmem-ts-coding etsi-its-spatem-ts-coding etsi-its-vam-ts-coding ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ etsi-its-cam-coding etsi-its-cam-ts-coding etsi-its-cpm-ts-coding etsi-its-denm-coding etsi-its-denm-ts-coding etsi-its-ivim-ts-coding etsi-its-mapem-ts-coding etsi-its-rtcmem-ts-coding etsi-its-spatem-ts-coding etsi-its-vam-ts-coding ];

  meta = {
    description = "C++ compatible C source code for ETSI ITS messages generated from ASN.1 using asn1c";
    license = with lib.licenses; [ mit ];
  };
}
