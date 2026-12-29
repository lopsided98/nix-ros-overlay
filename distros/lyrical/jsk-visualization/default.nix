
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, jsk-interactive-marker, jsk-rqt-plugins, jsk-rviz-plugins, ros-environment }:
buildRosPackage {
  pname = "ros-lyrical-jsk-visualization";
  version = "3.0.2-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_visualization-release/archive/release/lyrical/jsk_visualization/3.0.2-1.tar.gz";
    name = "3.0.2-1.tar.gz";
    sha256 = "f78a8bff816f424dfacff80dbd1fe8d826295d8924391b03d02cc1beef45fb96";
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
