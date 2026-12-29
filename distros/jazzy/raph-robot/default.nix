
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-lint-cmake, ament-cmake-xmllint, ament-lint-auto, raph, raph-bringup, raph-fw, raph-oak }:
buildRosPackage {
  pname = "ros-jazzy-raph-robot";
  version = "1.2.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_robot-release/archive/release/jazzy/raph_robot/1.2.2-1.tar.gz";
    name = "1.2.2-1.tar.gz";
    sha256 = "bd797f05e2d714e15d73e3bb208eeafe9b4e927935d3cc4c5eae4ae8224c9bc1";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-lint-cmake ament-cmake-xmllint ament-lint-auto ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ raph raph-bringup raph-fw raph-oak ];

  meta = {
    description = "Packages for Raph Rover running on the robot.";
    license = with lib.licenses; [ mit ];
  };
}
