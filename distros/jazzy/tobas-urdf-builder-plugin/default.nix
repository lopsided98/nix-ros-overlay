
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, qt5, rviz-common, rviz-default-plugins, rviz-rendering, tobas-constants, tobas-property-client, tobas-qt-tools, tobas-ros2-tools, tobas-std-tools, tobas-urdf }:
buildRosPackage {
  pname = "ros-jazzy-tobas-urdf-builder-plugin";
  version = "2.16.10-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_urdf_builder_plugin/2.16.10-2.tar.gz";
    name = "2.16.10-2.tar.gz";
    sha256 = "6f7406a8e01e00342d2d9120a74c9ee9ed3d9f06021b0a17ae0b86561ce88ee2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ qt5.qtbase rviz-common rviz-default-plugins rviz-rendering tobas-constants tobas-property-client tobas-qt-tools tobas-ros2-tools tobas-std-tools tobas-urdf ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "RViz panel plugin for interactively building and editing URDF robot models.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
