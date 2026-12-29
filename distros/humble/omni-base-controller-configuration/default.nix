
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, controller-manager, joint-state-broadcaster, ros2controlcli, topic-tools }:
buildRosPackage {
  pname = "ros-humble-omni-base-controller-configuration";
  version = "2.18.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/omni_base_robot-release/archive/release/humble/omni_base_controller_configuration/2.18.0-1.tar.gz";
    name = "2.18.0-1.tar.gz";
    sha256 = "f189e4af2a89d16f825bbe6531a220f14d388e86c54cba8452a542efa802d194";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ controller-manager joint-state-broadcaster ros2controlcli topic-tools ];

  meta = {
    description = "The omni_base_controller_configuration package";
    license = with lib.licenses; [ asl20 ];
  };
}
