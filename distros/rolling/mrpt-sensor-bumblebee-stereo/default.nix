
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-xmllint, ament-lint-auto, geometry-msgs, mrpt-hwdrivers, mrpt-sensorlib, rclcpp, ros-environment, sensor-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-rolling-mrpt-sensor-bumblebee-stereo";
  version = "0.5.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_sensors-release/archive/release/rolling/mrpt_sensor_bumblebee_stereo/0.5.1-1.tar.gz";
    name = "0.5.1-1.tar.gz";
    sha256 = "0f5bc8ed3c3205eb692fe2924823d7eb55100fb4d697c1bca7ab093b11966718";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment ];
  checkInputs = [ ament-cmake-xmllint ament-lint-auto ];
  propagatedBuildInputs = [ geometry-msgs mrpt-hwdrivers mrpt-sensorlib rclcpp sensor-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ geometry-msgs mrpt-hwdrivers mrpt-sensorlib rclcpp sensor-msgs tf2-ros ];

  meta = {
    description = "ROS node for Bumblebee Stereo Cameras using libdc1394 interface (based on mrpt-hwdrivers)";
    license = with lib.licenses; [ bsd3 ];
  };
}
