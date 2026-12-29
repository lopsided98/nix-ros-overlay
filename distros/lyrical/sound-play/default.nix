
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-auto, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-python, ament-index-python, boost, festival-stub, gst_all_1, launch-xml, python3Packages, rclcpp, rclpy, sound-play-msgs }:
buildRosPackage {
  pname = "ros-lyrical-sound-play";
  version = "0.4.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/audio_common-release/archive/release/lyrical/sound_play/0.4.2-1.tar.gz";
    name = "0.4.2-1.tar.gz";
    sha256 = "351ac78ee9b5af8cbd0781b1ebe91043b4d8ea37d9aaee5ca2fa6a3a4eb9a702";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-auto ament-cmake-python boost python3Packages.setuptools ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest rclcpp sound-play-msgs ];
  propagatedBuildInputs = [ festival-stub gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-ugly gst_all_1.gstreamer python3Packages.pygobject3 rclcpp sound-play-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-auto ament-cmake-python python3Packages.setuptools ];
  passthru.rosExecDepends = [ action-msgs ament-index-python launch-xml rclpy sound-play-msgs ];

  meta = {
    description = "sound_play provides a ROS node that translates commands on a ROS topic (<tt>robotsound</tt>) into sounds. The node supports built-in sounds, playing OGG/WAV files, and doing speech synthesis via festival. C++ and Python bindings allow this node to be used without understanding the details of the message format, allowing faster development and resilience to message format changes.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
