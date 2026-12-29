
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, launch, launch-pal, launch-param-builder, launch-ros, launch-testing-ament-cmake, robot-state-publisher, urdf-test, xacro }:
buildRosPackage {
  pname = "ros-lyrical-human-description";
  version = "2.0.2-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/human_description-release/archive/release/lyrical/human_description/2.0.2-3.tar.gz";
    name = "2.0.2-3.tar.gz";
    sha256 = "3d2d662fa6167a8956c2ddaa405d5795bed95698b1223dd43d4124fd3e268b50";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common launch-testing-ament-cmake robot-state-publisher urdf-test ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ launch launch-pal launch-param-builder launch-ros xacro ];

  meta = {
    description = "This package contains a parametric kinematic description of humans. 
        The files in this package are parsed and used by a variety of other 
        components, notably in the context of human-robot interaction.
        Most users will not interact directly with this package.";
    license = with lib.licenses; [ asl20 ];
  };
}
