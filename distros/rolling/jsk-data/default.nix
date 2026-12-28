
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_python3-gdown-pip, ament-cmake, ament-cmake-python, ament-index-python, cv-bridge, geometry-msgs, image-transport, jsk-ros1-ros2-compat, launch-ros, launch-testing, launch-testing-ament-cmake, message-filters, python3Packages, rclpy, ros-environment, ros2bag, std-srvs, tf2-ros, wget }:
buildRosPackage {
  pname = "ros-rolling-jsk-data";
  version = "3.0.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/jsk_common-release/archive/release/rolling/jsk_data/3.0.6-1.tar.gz";
    name = "3.0.6-1.tar.gz";
    sha256 = "2df4102c9984608ca1e2ba434b28ed4726b8ad2b8b20a8fdf62e71f95e9c8dc2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  checkInputs = [ launch-ros launch-testing launch-testing-ament-cmake python3Packages.freezegun python3Packages.imageio python3Packages.nose ];
  propagatedBuildInputs = [ _unresolved_python3-gdown-pip python3Packages.click python3Packages.paramiko python3Packages.pyyaml rclpy wget ];
  nativeBuildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment ];
  passthru.rosExecDepends = [ ament-index-python cv-bridge geometry-msgs image-transport jsk-ros1-ros2-compat message-filters rclpy ros2bag std-srvs tf2-ros ];

  meta = {
    description = "The jsk_data package";
    license = with lib.licenses; [ bsd3 ];
  };
}
