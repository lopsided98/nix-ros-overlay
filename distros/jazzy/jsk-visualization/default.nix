
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, jsk-interactive-marker, jsk-rqt-plugins, jsk-rviz-plugins, ros-environment }:
buildRosPackage {
  pname = "ros-jazzy-jsk-visualization";
  version = "3.0.2-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_visualization-release/archive/release/jazzy/jsk_visualization/3.0.2-1.tar.gz";
    name = "3.0.2-1.tar.gz";
    sha256 = "b3b6e36efeb1caae3395e3a0910bb41da6a7982cc4cd9f7069e6ee495dc39b4c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment ];
  nativeBuildInputs = [ ament-cmake ros-environment ];
  passthru.rosExecDepends = [ jsk-interactive-marker jsk-rqt-plugins jsk-rviz-plugins ];

  meta = {
    description = "<p>Metapackage that contains visualization package for jsk-ros-pkg</p>";
    license = with lib.licenses; [ bsd3 ];
  };
}
