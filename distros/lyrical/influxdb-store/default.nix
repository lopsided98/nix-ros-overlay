
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-influxdb-store";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/influxdb_store/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "6c0bc99c8794d50b00c9c3970ce0d7168b0c36719c03e3a1b93a2e03f65a9558";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat python3Packages.setuptools ros-environment ];
  propagatedBuildInputs = [ python3Packages.influxdb python3Packages.pytz ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat python3Packages.setuptools ros-environment ];
  passthru.rosExecDepends = [ jsk-ros1-ros2-compat rclpy sensor-msgs std-msgs ];

  meta = {
    description = "The influxdb_store package";
    license = with lib.licenses; [ bsd3 ];
  };
}
