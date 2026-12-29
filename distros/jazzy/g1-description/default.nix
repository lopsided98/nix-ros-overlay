
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, joint-state-publisher-gui, launch-ros, launch-xml, robot-state-publisher, ros2launch, rviz2, urdf }:
buildRosPackage {
  pname = "ros-jazzy-g1-description";
  version = "0.1.0-r1";

  src = fetchurl {
    url = "https://github.com/mqcmd196/unitree_ros-release/archive/release/jazzy/g1_description/0.1.0-1.tar.gz";
    name = "0.1.0-1.tar.gz";
    sha256 = "7dc8c7ae7696c06ef9095e66207a32cc82b1e0bb85d55cb072edf7f8e2d6f1e0";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ joint-state-publisher-gui launch-ros launch-xml robot-state-publisher ros2launch rviz2 urdf ];

  meta = {
    description = "Unitree G1 robot description (URDF and meshes)";
    license = with lib.licenses; [ bsd3 ];
  };
}
