
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake }:
buildRosPackage {
  pname = "ros-lyrical-wuji-hand2-2-description";
  version = "2026.12.7-r1";

  src = fetchurl {
    url = "https://github.com/wuji-technology/wuji-description-release/archive/release/lyrical/wuji_hand2_2_description/2026.12.7-1.tar.gz";
    name = "2026.12.7-1.tar.gz";
    sha256 = "2e8a51f1b8a79090429c0fc319c0cc907bd754fdd65a409cb91977b31f32a90b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Robot model description package for Wuji Hand 2.2 with URDF, MJCF, and USD assets for simulation and ROS2 visualization. Hand 2.2 is Hand 2.1 plus one tactile-sensor pad link per fingertip. This package provides left and right models with and without covers. Both variants share the hardware meshes.";
    license = with lib.licenses; [ mit ];
  };
}
