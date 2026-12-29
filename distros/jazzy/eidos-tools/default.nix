
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, eidos, eigen, gtsam, pcl, small-gicp-vendor, sqlite }:
buildRosPackage {
  pname = "ros-jazzy-eidos-tools";
  version = "0.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/wato_monorepo-release/archive/release/jazzy/eidos_tools/0.1.0-1.tar.gz";
    name = "0.1.0-1.tar.gz";
    sha256 = "03235705e5309552e04f0980b9c21c74e4466d0ef3e8cba3a83781eb1f697422";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ eidos eigen gtsam pcl small-gicp-vendor sqlite ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ eidos gtsam small-gicp-vendor ];

  meta = {
    description = "CLI tool for inspecting and exporting eidos .map files";
    license = with lib.licenses; [ asl20 ];
  };
}
