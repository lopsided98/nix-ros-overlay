
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, autoware-cmake, boost, nebula-core-common, nebula-core-decoders, nebula-robosense-common, ros-environment }:
buildRosPackage {
  pname = "ros-humble-nebula-robosense-decoders";
  version = "1.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/nebula-release/archive/release/humble/nebula_robosense_decoders/1.6.0-1.tar.gz";
    name = "1.6.0-1.tar.gz";
    sha256 = "96384d399f8140cd0a5296c1a00267b472806dcacc9e7e60d1585cd5db881469";
  };

  buildType = "ament_cmake";
  buildInputs = [ autoware-cmake ros-environment ];
  propagatedBuildInputs = [ boost nebula-core-common nebula-core-decoders nebula-robosense-common ];
  nativeBuildInputs = [ autoware-cmake ros-environment ];
  passthru.rosExecDepends = [ nebula-core-common nebula-core-decoders nebula-robosense-common ];

  meta = {
    description = "Nebula Robosense Decoders Library";
    license = with lib.licenses; [ asl20 ];
  };
}
