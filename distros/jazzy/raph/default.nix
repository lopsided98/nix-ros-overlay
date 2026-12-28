
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, raph-description, raph-interfaces, raph-teleop }:
buildRosPackage {
  pname = "ros-jazzy-raph";
  version = "1.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_common-release/archive/release/jazzy/raph/1.2.0-1.tar.gz";
    name = "1.2.0-1.tar.gz";
    sha256 = "73879b905b50af13894efe76b0cddd598bcc61a0b41eedb7102d5e6086f32b72";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ raph-description raph-interfaces raph-teleop ];

  meta = {
    description = "Packages for Raph Rover common to the robot and desktop";
    license = with lib.licenses; [ mit ];
  };
}
