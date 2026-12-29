
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, audio-capture, audio-common-msgs, audio-play, sound-play, sound-play-msgs }:
buildRosPackage {
  pname = "ros-lyrical-audio-common";
  version = "0.4.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/audio_common-release/archive/release/lyrical/audio_common/0.4.2-1.tar.gz";
    name = "0.4.2-1.tar.gz";
    sha256 = "4a5a2e69d8a5eb62132e5d0ea55fc48b22e953612e77be9bebc4f08dc5054996";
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
