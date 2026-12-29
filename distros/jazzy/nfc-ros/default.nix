
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-jazzy-nfc-ros";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/nfc_ros/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "b424f8947466c27cb8e145a9ecfc8c435271dcdf81f13b7849e4379e13e70b5a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ jsk-ros1-ros2-compat rclpy rosidl-default-runtime ];

  meta = {
    description = "The nfc_ros package";
    license = with lib.licenses; [ bsd3 ];
  };
}
