
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, autoware-cmake, boost, nebula-core-common, ros-environment }:
buildRosPackage {
  pname = "ros-humble-nebula-continental-common";
  version = "1.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/nebula-release/archive/release/humble/nebula_continental_common/1.6.0-1.tar.gz";
    name = "1.6.0-1.tar.gz";
    sha256 = "8c98e9d0291f3ecae9b22cbb9f7efc1543d361e5ccb5dd33e772e0f5cf878fe8";
  };

  buildType = "ament_cmake";
  buildInputs = [ autoware-cmake ros-environment ];
  propagatedBuildInputs = [ boost nebula-core-common ];
  nativeBuildInputs = [ autoware-cmake ros-environment ];
  passthru.rosExecDepends = [ nebula-core-common ];

  meta = {
    description = "Nebula Common Continental Libraries and headers";
    license = with lib.licenses; [ asl20 ];
  };
}
