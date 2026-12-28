
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-python, angles, audio-common-msgs, flac, geometry-msgs, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, sound-play-msgs, speech-recognition-msgs, std-msgs, tf-transformations, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-respeaker-ros";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/respeaker_ros/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "475560de3a6e32aa3e92dc3702bafcb782da3e393f9e9b6aec4e3929073c2e8b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  propagatedBuildInputs = [ flac python3Packages.numpy python3Packages.pyaudio ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  passthru.rosExecDepends = [ action-msgs angles audio-common-msgs geometry-msgs jsk-ros1-ros2-compat rclpy sound-play-msgs speech-recognition-msgs std-msgs tf-transformations tf2-ros ];

  meta = {
    description = "The respeaker_ros package";
    license = with lib.licenses; [ asl20 gpl2Only ];
  };
}
