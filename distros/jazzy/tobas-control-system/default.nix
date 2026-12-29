
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, libsForQt5, magic-enum, qt5, tobas-constants, tobas-drone-core, tobas-geographic, tobas-gui-common, tobas-mission-msgs-adapter, tobas-msgs-adapter, tobas-path-tools, tobas-property-client, tobas-qt-tools, tobas-ros2-tools, tobas-rqt-bridge, tobas-trajectory-generation }:
buildRosPackage {
  pname = "ros-jazzy-tobas-control-system";
  version = "2.16.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_control_system/2.16.11-1.tar.gz";
    name = "2.16.11-1.tar.gz";
    sha256 = "2a45e051fe75eb2675dfd8cd7dd741e20d0e436cbafaf66a38c10636b2ab891e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ libsForQt5.qwt magic-enum qt5.qtdeclarative qt5.qtlocation qt5.qtpositioning tobas-constants tobas-drone-core tobas-geographic tobas-gui-common tobas-mission-msgs-adapter tobas-msgs-adapter tobas-path-tools tobas-property-client tobas-qt-tools tobas-ros2-tools tobas-rqt-bridge tobas-trajectory-generation ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ magic-enum tobas-constants tobas-drone-core tobas-geographic tobas-gui-common tobas-mission-msgs-adapter tobas-msgs-adapter tobas-path-tools tobas-property-client tobas-qt-tools tobas-ros2-tools tobas-rqt-bridge tobas-trajectory-generation ];

  meta = {
    description = "Qt control dashboard for monitoring vehicles and planning and executing missions.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
