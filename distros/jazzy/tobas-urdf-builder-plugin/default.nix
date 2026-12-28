
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, qt5, rviz-common, rviz-default-plugins, rviz-rendering, tobas-constants, tobas-property-client, tobas-qt-tools, tobas-ros2-tools, tobas-std-tools, tobas-urdf }:
buildRosPackage {
  pname = "ros-jazzy-tobas-urdf-builder-plugin";
  version = "2.16.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_urdf_builder_plugin/2.16.11-1.tar.gz";
    name = "2.16.11-1.tar.gz";
    sha256 = "cca0e95e29d0e75edc2d1fb3958c57358044d88348469f42abffb51db6e5a96e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ qt5.qtbase rviz-common rviz-default-plugins rviz-rendering tobas-constants tobas-property-client tobas-qt-tools tobas-ros2-tools tobas-std-tools tobas-urdf ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rviz-common rviz-default-plugins rviz-rendering tobas-constants tobas-property-client tobas-qt-tools tobas-ros2-tools tobas-std-tools tobas-urdf ];

  meta = {
    description = "RViz panel plugin for interactively building and editing URDF robot models.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
