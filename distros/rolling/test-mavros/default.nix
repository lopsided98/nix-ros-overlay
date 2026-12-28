
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-index-python, ament-lint-auto, ament-lint-common, mavros, mavros-msgs, rclpy, std-msgs }:
buildRosPackage {
  pname = "ros-rolling-test-mavros";
  version = "2.18.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mavros-release/archive/release/rolling/test_mavros/2.18.0-1.tar.gz";
    name = "2.18.0-1.tar.gz";
    sha256 = "ee744ecb585ba9eb12068ac38d7bc2822a10aa9ff5385f94d5df7df19b58672f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ ament-index-python mavros mavros-msgs rclpy std-msgs ];

  meta = {
    description = "Tests of MAVROS against a real autopilot running as a simulation (SITL)";
    license = with lib.licenses; [ gpl3Only lgpl3Only bsdOriginal ];
  };
}
