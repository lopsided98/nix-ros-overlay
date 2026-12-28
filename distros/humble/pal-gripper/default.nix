
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, pal-gripper-controller-configuration, pal-gripper-description }:
buildRosPackage {
  pname = "ros-humble-pal-gripper";
  version = "3.6.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/pal_gripper-release/archive/release/humble/pal_gripper/3.6.6-1.tar.gz";
    name = "3.6.6-1.tar.gz";
    sha256 = "387bd2a93c4ec7254a049e13614a4ba83e1b015259a48618508161fe36abcc90";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ pal-gripper-controller-configuration pal-gripper-description ];

  meta = {
    description = "The pal_gripper package";
    license = with lib.licenses; [ asl20 ];
  };
}
