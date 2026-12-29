
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-cmake-ros, cv-bridge, depthai-ros-msgs, image-transport, launch-testing-ament-cmake, message-filters, opencv, python3Packages, rcl-interfaces, rclcpp, rclcpp-components, rclpy, sensor-msgs, vision-msgs, visualization-msgs }:
buildRosPackage {
  pname = "ros-lyrical-depthai-filters";
  version = "3.5.0-r1";

  src = fetchurl {
    url = "https://github.com/luxonis/depthai-ros-release/archive/release/lyrical/depthai_filters/3.5.0-1.tar.gz";
    name = "3.5.0-1.tar.gz";
    sha256 = "10d87e09c2f0c2e24179f92cf77c5f88c3b1b22947d7ed9319603c5f55ff20c5";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-cmake-ros launch-testing-ament-cmake python3Packages.numpy rcl-interfaces rclpy ];
  propagatedBuildInputs = [ cv-bridge depthai-ros-msgs image-transport message-filters opencv opencv.cxxdev rclcpp rclcpp-components sensor-msgs vision-msgs visualization-msgs ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ cv-bridge depthai-ros-msgs image-transport message-filters rclcpp rclcpp-components sensor-msgs vision-msgs visualization-msgs ];

  meta = {
    description = "Depthai filters package";
    license = with lib.licenses; [ mit ];
  };
}
