
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, etsi-its-coding, etsi-its-conversion, etsi-its-msgs, etsi-its-msgs-utils }:
buildRosPackage {
  pname = "ros-humble-etsi-its-messages";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/etsi_its_messages-release/archive/release/humble/etsi_its_messages/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "b77d4489bded9f5320c1302c7202d07e0fc40a445bf63bdb21fcb93e88957e27";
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
