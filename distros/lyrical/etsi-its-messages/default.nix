
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-coding, etsi-its-conversion, etsi-its-msgs, etsi-its-msgs-utils }:
buildRosPackage {
  pname = "ros-lyrical-etsi-its-messages";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/lyrical/etsi_its_messages/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "e610e8b1ac7e4b46d68a29e959dde113fef63e75b91b42540a0dd4a649be9917";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ etsi-its-coding etsi-its-conversion etsi-its-msgs etsi-its-msgs-utils ];

  meta = {
    description = "ROS support for ETSI ITS messages";
    license = with lib.licenses; [ mit ];
  };
}
