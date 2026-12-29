
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-lint-cmake, ament-cmake-xmllint, ament-lint-auto, robot-state-publisher, xacro }:
buildRosPackage {
  pname = "ros-jazzy-raph-description";
  version = "1.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_common-release/archive/release/jazzy/raph_description/1.2.0-1.tar.gz";
    name = "1.2.0-1.tar.gz";
    sha256 = "2bb7e7db72c4d2002b0c0e825b4d5d480932681d467471186514356da4894a29";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-lint-cmake ament-cmake-xmllint ament-lint-auto ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ robot-state-publisher xacro ];

  meta = {
    description = "URDF Description package for Raph Rover";
    license = with lib.licenses; [ mit ];
  };
}
