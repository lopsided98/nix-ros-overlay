
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-denm-coding, etsi-its-denm-msgs, etsi-its-primitives-conversion }:
buildRosPackage {
  pname = "ros-lyrical-etsi-its-denm-conversion";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/lyrical/etsi_its_denm_conversion/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "16e6d95168bc00fbe4e45b8c6c9117b346a2f179c9c90d03a0420657185d7532";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ etsi-its-denm-coding etsi-its-denm-msgs etsi-its-primitives-conversion ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ etsi-its-denm-coding etsi-its-denm-msgs etsi-its-primitives-conversion ];

  meta = {
    description = "Conversion functions for converting ROS messages to and from ASN.1-encoded ETSI ITS DENMs";
    license = with lib.licenses; [ mit ];
  };
}
