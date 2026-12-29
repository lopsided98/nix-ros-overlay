
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mola-kernel, mrpt-gui, mrpt-maps, mrpt-opengl, mrpt-viz }:
buildRosPackage {
  pname = "ros-jazzy-mola-viz";
  version = "3.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/jazzy/mola_viz/3.8.0-1.tar.gz";
    name = "3.8.0-1.tar.gz";
    sha256 = "643ddb3fc82d8d2c055f7b320e50a2f1b36a488aef3d330ad82ae8fa4a74dc0b";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  propagatedBuildInputs = [ mola-kernel mrpt-gui mrpt-maps mrpt-opengl mrpt-viz ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ mola-kernel mrpt-gui mrpt-maps mrpt-opengl mrpt-viz ];

  meta = {
    description = "GUI for MOLA";
    license = with lib.licenses; [ gpl3Only ];
  };
}
