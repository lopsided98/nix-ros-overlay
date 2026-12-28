
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cli11, cmake, gtsam, mola-common, mola-gtsam-factors, mola-yaml, mp2p-icp, mrpt-maps, mrpt-poses }:
buildRosPackage {
  pname = "ros-rolling-mola-georeferencing";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola_state_estimation-release/archive/release/rolling/mola_georeferencing/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "a5dddebf2bf22f490d5f78e589c9c54503dfdf9eb2cf0ee219de3912ad90ebc5";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  propagatedBuildInputs = [ cli11 gtsam mola-common mola-gtsam-factors mola-yaml mp2p-icp mrpt-maps mrpt-poses ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ gtsam mola-common mola-gtsam-factors mola-yaml mp2p-icp mrpt-maps mrpt-poses ];

  meta = {
    description = "C++ library for georeferencing key-frame maps (simplemaps) and related CLI tools";
    license = with lib.licenses; [ gpl3Only ];
  };
}
