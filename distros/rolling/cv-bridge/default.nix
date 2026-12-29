
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-ros, ament-cmake-ros-core, ament-index-python, ament-lint-auto, ament-lint-common, opencv, python-cmake-module, python3Packages, rclcpp, sensor-msgs }:
buildRosPackage {
  pname = "ros-rolling-cv-bridge";
  version = "5.0.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/vision_opencv-release/archive/release/rolling/cv_bridge/5.0.0-1.tar.gz";
    name = "5.0.0-1.tar.gz";
    sha256 = "b3c3720807b5a3d4326b0d2eb59978f57fadc963036c4c32a2ac5d0908b54ec2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros python-cmake-module python3Packages.nanobind ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-cmake-ros-core opencv opencv.cxxdev python3Packages.numpy python3Packages.opencv4 rclcpp sensor-msgs ];
  nativeBuildInputs = [ ament-cmake-ros ament-cmake-ros-core python-cmake-module ];
  passthru.rosExecDepends = [ ament-index-python rclcpp sensor-msgs ];

  meta = {
    description = "This contains CvBridge, which converts between ROS 2 Image messages and OpenCV images.";
    license = with lib.licenses; [ asl20 bsdOriginal ];
  };
}
