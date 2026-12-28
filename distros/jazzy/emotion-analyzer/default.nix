
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, audio-capture, audio-common-msgs, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-emotion-analyzer";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/emotion_analyzer/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "3b4394bdc307c7a2a0c253d0207b227680ba97c42ef71421d1cfa37a6e0fdb1c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  propagatedBuildInputs = [ python3Packages.pydub python3Packages.soundfile std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ audio-capture audio-common-msgs jsk-ros1-ros2-compat rclpy rosidl-default-runtime std-msgs ];

  meta = {
    description = "The emotion_analyzer package";
    license = with lib.licenses; [ bsd3 ];
  };
}
