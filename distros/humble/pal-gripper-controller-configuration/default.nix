
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, controller-manager, joint-trajectory-controller, position-controllers }:
buildRosPackage {
  pname = "ros-humble-pal-gripper-controller-configuration";
  version = "3.6.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/pal_gripper-release/archive/release/humble/pal_gripper_controller_configuration/3.6.6-1.tar.gz";
    name = "3.6.6-1.tar.gz";
    sha256 = "850571565947c5c935e2d2e6e753ebf23db57570d98fc519466b18995f50314f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ controller-manager joint-trajectory-controller position-controllers ];

  meta = {
    description = "The pal_gripper_controller_configuration package";
    license = with lib.licenses; [ asl20 ];
  };
}
