
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, python3Packages, rclpy, sensor-msgs }:
buildRosPackage {
  pname = "ros-humble-camera-info-manager-py";
  version = "3.1.13-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/image_common-release/archive/release/humble/camera_info_manager_py/3.1.13-1.tar.gz";
    name = "3.1.13-1.tar.gz";
    sha256 = "478ae41bb95c1801d46c10db9fa698d53982af6310d1d0d29d9999d9751df085";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.pyyaml python3Packages.rospkg rclpy sensor-msgs ];
  passthru.rosExecDepends = [ ament-index-python rclpy sensor-msgs ];

  meta = {
    description = "Python interface for camera calibration information.

    This ROS package provides a CameraInfo interface for Python camera
    drivers similar to the C++ camera_info_manager package.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
