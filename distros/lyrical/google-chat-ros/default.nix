
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-python, gdrive-ros, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, sound-play-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-google-chat-ros";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/google_chat_ros/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "30933113f76b9c68231bf86a38f6547292637fce27d5f15cd7cdfb1c5b4678f6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat python3Packages.setuptools ros-environment rosidl-default-generators ];
  propagatedBuildInputs = [ action-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat python3Packages.setuptools ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ action-msgs gdrive-ros jsk-ros1-ros2-compat rclpy rosidl-default-runtime sound-play-msgs std-msgs ];

  meta = {
    description = "Use Google Chat API clients via ROS";
    license = with lib.licenses; [ bsd3 ];
  };
}
