
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-python, ament-index-python, audio-capture, audio-common-msgs, flac, jsk-data, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, sound-play, sound-play-msgs, sound-theme-freedesktop, speech-recognition-msgs, std-msgs, std-srvs }:
buildRosPackage {
  pname = "ros-lyrical-ros-speech-recognition";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/ros_speech_recognition/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "c7a0245caee5ea8e57fe941aad9a267c5f543623279f44b788470d359bf88e32";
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
