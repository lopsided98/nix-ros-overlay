
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, camera-calibration-parsers, camera-info-manager, class-loader, gst_all_1, image-transport, rclcpp, rclcpp-components, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-gscam";
  version = "2.0.4-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/gscam-release/archive/release/lyrical/gscam/2.0.4-3.tar.gz";
    name = "2.0.4-3.tar.gz";
    sha256 = "6f69087c9b7010f78cefdd36cbb94f0a4716c4087990642cc6c393fc528f6d09";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ camera-calibration-parsers camera-info-manager class-loader gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gstreamer image-transport rclcpp rclcpp-components sensor-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ camera-calibration-parsers camera-info-manager class-loader image-transport rclcpp rclcpp-components sensor-msgs ];

  meta = {
    description = "A ROS camera driver that uses gstreamer to connect to
    devices such as webcams.";
    license = with lib.licenses; [ asl20 ];
  };
}
