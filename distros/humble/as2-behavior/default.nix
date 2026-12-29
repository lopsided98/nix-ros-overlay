
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, as2-core, as2-msgs, rclcpp, std-msgs, std-srvs }:
buildRosPackage {
  pname = "ros-humble-as2-behavior";
  version = "1.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/aerostack2-release/archive/release/humble/as2_behavior/1.1.3-1.tar.gz";
    name = "1.1.3-1.tar.gz";
    sha256 = "d77a8ef0a39de6896bb6c4942177b977caa16f6ffc99ffb58bfc9c5688d85b14";
  };

  buildType = "ament_cmake";
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-cmake as2-core as2-msgs rclcpp std-msgs std-srvs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-cmake as2-core as2-msgs rclcpp std-msgs std-srvs ];

  meta = {
    description = "Aerostack2 Behavior Class";
    license = with lib.licenses; [ bsd3 ];
  };
}
