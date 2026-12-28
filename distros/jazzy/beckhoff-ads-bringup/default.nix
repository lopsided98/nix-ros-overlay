
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, controller-manager, robot-state-publisher, xacro }:
buildRosPackage {
  pname = "ros-jazzy-beckhoff-ads-bringup";
  version = "1.0.0-r1";

  src = fetchurl {
    url = "https://github.com/b-robotized/beckhoff_ads_driver-release/archive/release/jazzy/beckhoff_ads_bringup/1.0.0-1.tar.gz";
    name = "1.0.0-1.tar.gz";
    sha256 = "0d07304441f2e7df0fd4ddd84446b978a363a055dd4332c5efb993ceb2f7d319";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ controller-manager robot-state-publisher xacro ];

  meta = {
    description = "Demo bringup package for beckhoff_ads_hardware_interface";
    license = with lib.licenses; [ asl20 ];
  };
}
