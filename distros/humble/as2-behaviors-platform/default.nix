
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, as2-behavior, as2-core, as2-msgs, rclcpp, rclcpp-action }:
buildRosPackage {
  pname = "ros-humble-as2-behaviors-platform";
  version = "1.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/aerostack2-release/archive/release/humble/as2_behaviors_platform/1.1.3-1.tar.gz";
    name = "1.1.3-1.tar.gz";
    sha256 = "9987c116c5ccdc6f4fd3dab903794826a932d2f84959eec7b7448cdd23574b0d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ as2-behavior as2-core as2-msgs rclcpp rclcpp-action ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ as2-behavior as2-core as2-msgs rclcpp rclcpp-action ];

  meta = {
    description = "Aerostack2 core package which contains launchers for the basic behaviors";
    license = with lib.licenses; [ bsd3 ];
  };
}
