
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, audio-capture, audio-common-msgs, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-emotion-analyzer";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/emotion_analyzer/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "780c0e145b7e08298561fc82b3e5095e19eadaf208efcf6f4ec82492dcfe7d07";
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
