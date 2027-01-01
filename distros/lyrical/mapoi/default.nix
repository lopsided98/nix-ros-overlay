
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, mapoi-interfaces, mapoi-rviz-plugins, mapoi-server, mapoi-webui }:
buildRosPackage {
  pname = "ros-lyrical-mapoi";
  version = "0.6.1-r1";

  src = fetchurl {
    url = "https://github.com/shimz-robotics/mapoi-release/archive/release/lyrical/mapoi/0.6.1-1.tar.gz";
    name = "0.6.1-1.tar.gz";
    sha256 = "47874ab93ce0d30ddda56b9eb59197aa048d2947e52fe5e5ae96b534925d4eeb";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ mapoi-interfaces mapoi-rviz-plugins mapoi-server mapoi-webui ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Metapackage for mapoi: map and POI management for Navigation2";
    license = with lib.licenses; [ mit ];
  };
}
