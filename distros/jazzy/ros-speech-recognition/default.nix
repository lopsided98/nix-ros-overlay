
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-python, ament-index-python, audio-capture, audio-common-msgs, flac, jsk-data, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, sound-play, sound-play-msgs, sound-theme-freedesktop, speech-recognition-msgs, std-msgs, std-srvs }:
buildRosPackage {
  pname = "ros-jazzy-ros-speech-recognition";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/ros_speech_recognition/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "be43f0e9c73ea9ed5a177450b6c4cb57e29ac7861fc3c696f558cd2f4c0bda2a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ros-environment ];
  propagatedBuildInputs = [ action-msgs ament-index-python audio-capture audio-common-msgs flac jsk-data jsk-ros1-ros2-compat python3Packages.numpy rclpy sound-play sound-play-msgs sound-theme-freedesktop speech-recognition-msgs std-msgs std-srvs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];

  meta = {
    description = "ROS wrapper for Python SpeechRecognition library";
    license = with lib.licenses; [ bsd3 asl20 ];
  };
}
