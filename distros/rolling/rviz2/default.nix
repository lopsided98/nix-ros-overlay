
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-lint-cmake, ament-cmake-ros-core, ament-lint-auto, ament-lint-common, qt6, rviz-common, rviz-default-plugins, rviz-ogre-vendor }:
buildRosPackage {
  pname = "ros-rolling-rviz2";
  version = "17.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rviz-release/archive/release/rolling/rviz2/17.2.0-1.tar.gz";
    name = "17.2.0-1.tar.gz";
    sha256 = "6952c3ff932d03bff853090ac89daa38b646543d06041d5bfc4865f377c74d9e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-ros-core qt6.qtbase ];
  checkInputs = [ ament-cmake-lint-cmake ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ rviz-common rviz-ogre-vendor ];
  nativeBuildInputs = [ ament-cmake ament-cmake-ros-core ];
  passthru.rosExecDepends = [ rviz-common rviz-default-plugins rviz-ogre-vendor ];

  meta = {
    description = "3D visualization tool for ROS.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
