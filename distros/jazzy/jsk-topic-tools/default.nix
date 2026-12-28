
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-cmake-clang-format, ament-cmake-pytest, ament-cmake-python, boost, geometry-msgs, jsk-ros1-ros2-compat, launch-ros, launch-testing, launch-testing-ament-cmake, lifecycle-msgs, python3Packages, rclcpp, rclcpp-components, rclcpp-lifecycle, rclpy, ros-environment, sensor-msgs, std-msgs, tf2-eigen, tf2-msgs }:
buildRosPackage {
  pname = "ros-jazzy-jsk-topic-tools";
  version = "3.0.6-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_common-release/archive/release/jazzy/jsk_topic_tools/3.0.6-1.tar.gz";
    name = "3.0.6-1.tar.gz";
    sha256 = "28de3f91a4f7029f16d1a7db59b9af218c222971ecf9281d73008e7d6f46060c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ament-cmake-python boost ros-environment ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-pytest launch-ros launch-testing launch-testing-ament-cmake ];
  propagatedBuildInputs = [ geometry-msgs jsk-ros1-ros2-compat lifecycle-msgs python3Packages.numpy python3Packages.opencv4 python3Packages.scipy rclcpp rclcpp-components rclcpp-lifecycle std-msgs tf2-eigen tf2-msgs ];
  nativeBuildInputs = [ ament-cmake-auto ros-environment ];
  passthru.rosExecDepends = [ geometry-msgs jsk-ros1-ros2-compat lifecycle-msgs rclcpp rclcpp-components rclcpp-lifecycle rclpy sensor-msgs std-msgs tf2-eigen tf2-msgs ];

  meta = {
    description = "jsk_topic_tools";
    license = with lib.licenses; [ bsd3 ];
  };
}
