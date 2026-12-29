
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, std-srvs, uhubctl }:
buildRosPackage {
  pname = "ros-jazzy-jsk-power-switching-tools";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/jsk_power_switching_tools/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "3b9ecdcc5aa0abf0abcd2af2788a6211a362b6a30d32b3bb421b3f25fd15bf66";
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
