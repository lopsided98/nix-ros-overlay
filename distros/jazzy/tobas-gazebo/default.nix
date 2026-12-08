
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, tobas-gazebo-common, tobas-gazebo-conversions, tobas-gazebo-gui-plugins, tobas-gazebo-msgs, tobas-gazebo-ros, tobas-gazebo-sim, tobas-gazebo-system-plugins, tobas-gazebo-tools }:
buildRosPackage {
  pname = "ros-jazzy-tobas-gazebo";
  version = "2.16.10-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_gazebo/2.16.10-2.tar.gz";
    name = "2.16.10-2.tar.gz";
    sha256 = "4fa4799865135c01e35848f4fbaac5124dbf0b3a59992d473b1b02bb243c9a9d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ tobas-gazebo-common tobas-gazebo-conversions tobas-gazebo-gui-plugins tobas-gazebo-msgs tobas-gazebo-ros tobas-gazebo-sim tobas-gazebo-system-plugins tobas-gazebo-tools ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Aggregation package for Tobas Gazebo simulation integration.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
