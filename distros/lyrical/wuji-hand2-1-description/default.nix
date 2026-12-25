
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake }:
buildRosPackage {
  pname = "ros-lyrical-wuji-hand2-1-description";
  version = "2026.12.7-r1";

  src = fetchurl {
    url = "https://github.com/wuji-technology/wuji-description-release/archive/release/lyrical/wuji_hand2_1_description/2026.12.7-1.tar.gz";
    name = "2026.12.7-1.tar.gz";
    sha256 = "d298f25ff1e60d6f4a4c398d4e43627d8258a5a471707670cf18063812fe0399";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Robot model description package for Wuji Hand 2.1 with URDF, MJCF, and USD assets for simulation and ROS2 visualization. Hand 2.1 keeps the frozen Wuji Hand 2 coordinate contract, is rooted at its arm-flange mount link, and adds a wrist IMU frame. This package provides left and right models with and without covers. Both variants share the hardware meshes.";
    license = with lib.licenses; [ mit ];
  };
}
