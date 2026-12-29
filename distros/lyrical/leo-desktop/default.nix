
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, leo, leo-viz }:
buildRosPackage {
  pname = "ros-lyrical-leo-desktop";
  version = "3.0.0-r4";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/leo_desktop-release/archive/release/lyrical/leo_desktop/3.0.0-4.tar.gz";
    name = "3.0.0-4.tar.gz";
    sha256 = "e1ef30214de6e16b9d70eceb1082e3ae7122a70b1b1c1cfe221efc376f488fa3";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ leo leo-viz ];

  meta = {
    description = "Metapackage of software for operating Leo Rover from ROS desktop";
    license = with lib.licenses; [ mit ];
  };
}
