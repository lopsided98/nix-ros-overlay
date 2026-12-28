
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, audio-capture, audio-common-msgs, audio-play, sound-play, sound-play-msgs }:
buildRosPackage {
  pname = "ros-jazzy-audio-common";
  version = "0.4.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/audio_common-release/archive/release/jazzy/audio_common/0.4.2-1.tar.gz";
    name = "0.4.2-1.tar.gz";
    sha256 = "af5170ff569c7aa93a1b16143e46eafa51297ec768d5bfbbc38e0866628e0565";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ audio-capture audio-common-msgs audio-play sound-play sound-play-msgs ];

  meta = {
    description = "Common code for working with audio in ROS";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
