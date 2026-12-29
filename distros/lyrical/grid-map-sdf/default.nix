
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, grid-map-cmake-helpers, grid-map-core, pcl }:
buildRosPackage {
  pname = "ros-lyrical-grid-map-sdf";
  version = "2.5.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/grid_map-release/archive/release/lyrical/grid_map_sdf/2.5.1-1.tar.gz";
    name = "2.5.1-1.tar.gz";
    sha256 = "e2a8e4c8a7ae28851f2e500204ed341fa9840c0a4e21f48fb081f2a3c111813f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake grid-map-cmake-helpers ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ grid-map-core pcl ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ grid-map-core ];

  meta = {
    description = "Generates signed distance fields from grid maps.";
    license = with lib.licenses; [ bsdOriginal gpl2Plus ];
  };
}
