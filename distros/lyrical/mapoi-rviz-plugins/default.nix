
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-auto, ament-cmake-gtest, geometry-msgs, mapoi-interfaces, qt5or6, rviz-common, rviz-default-plugins, std-srvs, tf2 }:
buildRosPackage {
  pname = "ros-lyrical-mapoi-rviz-plugins";
  version = "0.6.1-r1";

  src = fetchurl {
    url = "https://github.com/shimz-robotics/mapoi-release/archive/release/lyrical/mapoi_rviz_plugins/0.6.1-1.tar.gz";
    name = "0.6.1-1.tar.gz";
    sha256 = "424cd0b995654466951fa8f6f5da7d287ba8b2529b602ae50c59c7b3bea07e06";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ ament-cmake-auto geometry-msgs mapoi-interfaces qt5or6.qtbase rviz-common rviz-default-plugins std-srvs tf2 ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Rviz2 plugins for mapoi";
    license = with lib.licenses; [ mit ];
  };
}
