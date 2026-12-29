
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, rqt-gui-py }:
buildRosPackage {
  pname = "ros-lyrical-slider-publisher";
  version = "2.5.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/slider_publisher-release/archive/release/lyrical/slider_publisher/2.5.0-2.tar.gz";
    name = "2.5.0-2.tar.gz";
    sha256 = "f9b93dfc9eff2ac1c3e83d7952edf1801f670d29bd9f28873ae1a0e6b1b28c35";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rqt-gui-py ];

  meta = {
    description = "This packages proposes a slider-based publisher node similar to the joint_state_publisher, but that can publish any type of message or call services.";
    license = with lib.licenses; [ mit ];
  };
}
