
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-influxdb-store";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/influxdb_store/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "6f1af1445ea640274daebb76c001f0e613a8b0f3f8080fadb59d2bfed8baa0b8";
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
