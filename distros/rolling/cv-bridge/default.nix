
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-ros, ament-cmake-ros-core, ament-index-python, ament-lint-auto, ament-lint-common, opencv, python-cmake-module, python3Packages, rclcpp, sensor-msgs }:
buildRosPackage {
  pname = "ros-rolling-cv-bridge";
  version = "4.1.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/vision_opencv-release/archive/release/rolling/cv_bridge/4.1.1-1.tar.gz";
    name = "4.1.1-1.tar.gz";
    sha256 = "5d93514c19837aaa503f77890db92bef4068e91c3337b37d1a0308cd558ff937";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros opencv.cxxdev python-cmake-module python3Packages.nanobind ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-cmake-ros-core ament-index-python opencv python3Packages.numpy python3Packages.opencv4 rclcpp sensor-msgs ];
  nativeBuildInputs = [ ament-cmake-ros ament-cmake-ros-core python-cmake-module ];

  meta = {
    description = "This contains CvBridge, which converts between ROS 2 Image messages and OpenCV images.";
    license = with lib.licenses; [ asl20 bsdOriginal ];
  };
}
