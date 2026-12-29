
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, autoware-cmake, boost, continental-msgs, diagnostic-msgs, nebula-continental-common, nebula-core-common, nebula-msgs, ros-environment }:
buildRosPackage {
  pname = "ros-humble-nebula-continental-decoders";
  version = "1.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/nebula-release/archive/release/humble/nebula_continental_decoders/1.6.0-1.tar.gz";
    name = "1.6.0-1.tar.gz";
    sha256 = "7e7d014e667ce659e97172ec768e94e62b2f1184695c9c93eabb09822c5586c2";
  };

  buildType = "ament_cmake";
  buildInputs = [ autoware-cmake ros-environment ];
  propagatedBuildInputs = [ boost continental-msgs diagnostic-msgs nebula-continental-common nebula-core-common nebula-msgs ];
  nativeBuildInputs = [ autoware-cmake ros-environment ];
  passthru.rosExecDepends = [ continental-msgs diagnostic-msgs nebula-continental-common nebula-core-common nebula-msgs ];

  meta = {
    description = "Nebula Continental Decoders Library";
    license = with lib.licenses; [ asl20 ];
  };
}
