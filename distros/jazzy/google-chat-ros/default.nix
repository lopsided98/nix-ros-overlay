
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-python, gdrive-ros, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, sound-play-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-google-chat-ros";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/google_chat_ros/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "7ed70026cd8bc8b9cde984db8f8239c5f9b7953b3051fbd76242c1daa98405da";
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
