
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, ament-lint-auto, ament-lint-common, class-loader, cv-bridge, eigen, image-transport, message-filters, opencv, rcl-interfaces, rclcpp, rclcpp-components, sensor-msgs, swri-geometry-util, swri-math-util, swri-opencv-util, tf2 }:
buildRosPackage {
  pname = "ros-rolling-swri-image-util";
  version = "4.0.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/marti_common-release/archive/release/rolling/swri_image_util/4.0.0-1.tar.gz";
    name = "4.0.0-1.tar.gz";
    sha256 = "c766a36a673eb3c1b51e53933dc9f8bb870d8e55c297bf3044b995955ee31ffa";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake eigen ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common class-loader ];
  propagatedBuildInputs = [ ament-index-cpp cv-bridge image-transport message-filters opencv opencv.cxxdev rcl-interfaces rclcpp rclcpp-components sensor-msgs swri-geometry-util swri-math-util swri-opencv-util tf2 ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "A package of commonly used image manipulation utilities and composable nodes.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
