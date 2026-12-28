
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-cmake-ros, cv-bridge, depthai-ros-msgs-v3, image-transport, launch-testing-ament-cmake, message-filters, opencv, python3Packages, rcl-interfaces, rclcpp, rclcpp-components, rclpy, sensor-msgs, vision-msgs, visualization-msgs }:
buildRosPackage {
  pname = "ros-humble-depthai-filters-v3";
  version = "3.5.0-r1";

  src = fetchurl {
    url = "https://github.com/luxonis/depthai-ros-v3-release/archive/release/humble/depthai_filters_v3/3.5.0-1.tar.gz";
    name = "3.5.0-1.tar.gz";
    sha256 = "cb497b563c29cb2f38ee52978a1694d9d60313ad3e353c8b8105277ee4f7e93a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-cmake-ros launch-testing-ament-cmake python3Packages.numpy rcl-interfaces rclpy ];
  propagatedBuildInputs = [ cv-bridge depthai-ros-msgs-v3 image-transport message-filters opencv opencv.cxxdev rclcpp rclcpp-components sensor-msgs vision-msgs visualization-msgs ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ cv-bridge depthai-ros-msgs-v3 image-transport message-filters rclcpp rclcpp-components sensor-msgs vision-msgs visualization-msgs ];

  meta = {
    description = "Depthai filters package";
    license = with lib.licenses; [ mit ];
  };
}
