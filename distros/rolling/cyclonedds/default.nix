
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, iceoryx-hoofs, iceoryx-posh, openssl }:
buildRosPackage {
  pname = "ros-rolling-cyclonedds";
  version = "11.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/cyclonedds-release/archive/release/rolling/cyclonedds/11.1.0-1.tar.gz";
    name = "11.1.0-1.tar.gz";
    sha256 = "c47b25aca1cbce79eb90f9dbf4a5c5fb3e75aae25bbe4a3f2dd3179c9b9e88ee";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  propagatedBuildInputs = [ iceoryx-hoofs iceoryx-posh openssl ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ iceoryx-hoofs iceoryx-posh ];

  meta = {
    description = "Eclipse Cyclone DDS is a very performant and robust open-source DDS implementation. Cyclone DDS is developed completely in the open as an Eclipse IoT project.";
    license = with lib.licenses; [ epl20 bsd3 ];
  };
}
