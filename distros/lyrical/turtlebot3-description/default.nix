
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, urdf, xacro }:
buildRosPackage {
  pname = "ros-lyrical-turtlebot3-description";
  version = "2.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/turtlebot3-release/archive/release/lyrical/turtlebot3_description/2.4.1-1.tar.gz";
    name = "2.4.1-1.tar.gz";
    sha256 = "ea3901f9848109849a0d21f54c8af4bf43242e49b4637a79e01452bddcbf3c2f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ urdf xacro ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ urdf xacro ];

  meta = {
    description = "3D models of the TurtleBot3 for simulation and visualization";
    license = with lib.licenses; [ asl20 ];
  };
}
