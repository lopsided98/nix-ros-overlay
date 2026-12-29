
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-mypy, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, python3Packages, rclpy, sensor-msgs }:
buildRosPackage {
  pname = "ros-rolling-camera-info-manager-py";
  version = "7.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/image_common-release/archive/release/rolling/camera_info_manager_py/7.1.0-1.tar.gz";
    name = "7.1.0-1.tar.gz";
    sha256 = "feef3af7fabf34d1ea56f6d3b0c9cf26564ab99d0b2eacd40592516d19f004ab";
  };

  buildType = "ament_python";
  checkInputs = [ ament-cmake-mypy ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest python3Packages.types-pyyaml ];
  propagatedBuildInputs = [ python3Packages.pyyaml ];
  passthru.rosExecDepends = [ ament-index-python rclpy sensor-msgs ];

  meta = {
    description = "Python interface for camera calibration information.

    This ROS package provides a CameraInfo interface for Python camera
    drivers similar to the C++ camera_info_manager package.";
    license = with lib.licenses; [ bsd3 ];
  };
}
