
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, std-srvs, uhubctl }:
buildRosPackage {
  pname = "ros-lyrical-jsk-power-switching-tools";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/jsk_power_switching_tools/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "8c0a45e0b52657ff01b0f449e80c831b97b2235beb446bbbb1b1ab5d66a0217b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  propagatedBuildInputs = [ python3Packages.pyserial uhubctl ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  passthru.rosExecDepends = [ jsk-ros1-ros2-compat rclpy std-srvs ];

  meta = {
    description = "ROS tools for power switching tools";
    license = with lib.licenses; [ bsd3 ];
  };
}
