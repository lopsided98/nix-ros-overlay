
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-lint-cmake, ament-cmake-xmllint, ament-lint-auto, compressed-depth-image-transport, image-transport, laser-filters, raph-description, raph-fw, raph-interfaces, raph-oak, rosapi, rosbridge-server, rplidar-driver, web-video-server }:
buildRosPackage {
  pname = "ros-jazzy-raph-bringup";
  version = "1.2.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_robot-release/archive/release/jazzy/raph_bringup/1.2.2-1.tar.gz";
    name = "1.2.2-1.tar.gz";
    sha256 = "075a6d8221cf20d4f0b4afed1ac6781555974eb4d62198655e17c9f0c6d35c57";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-lint-cmake ament-cmake-xmllint ament-lint-auto ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ compressed-depth-image-transport image-transport laser-filters raph-description raph-fw raph-interfaces raph-oak rosapi rosbridge-server rplidar-driver web-video-server ];

  meta = {
    description = "Scripts and launch files for starting basic Raph Rover functionalities.";
    license = with lib.licenses; [ mit ];
  };
}
