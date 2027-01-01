
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, controller-manager-msgs, launch-testing-ros, rclpy, sensor-msgs }:
buildRosPackage {
  pname = "ros-rolling-controller-manager-testing";
  version = "6.15.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_control-release/archive/release/rolling/controller_manager_testing/6.15.0-1.tar.gz";
    name = "6.15.0-1.tar.gz";
    sha256 = "413ee270477dcf934a0f49f271bd361d8a8bc2379432eb0edb1adc63f9a5f844";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ];
  propagatedBuildInputs = [ controller-manager-msgs launch-testing-ros rclpy sensor-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];

  meta = {
    description = "Helpers for launch tests of ros2_control setups, e.g., to check that controllers are running";
    license = with lib.licenses; [ asl20 bsd3 ];
  };
}
