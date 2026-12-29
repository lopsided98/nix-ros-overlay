
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, audio-video-recorder, dynamic-tf-publisher, image-view2, jsk-rosbag-tools, jsk-tools, jsk-topic-tools, ros-environment }:
buildRosPackage {
  pname = "ros-rolling-jsk-common";
  version = "3.0.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/jsk_common-release/archive/release/rolling/jsk_common/3.0.6-1.tar.gz";
    name = "3.0.6-1.tar.gz";
    sha256 = "b611e67b611776d15199764b10992b486c7e3f27384b3d4e5e67e293fba8ad9d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment ];
  nativeBuildInputs = [ ament-cmake ros-environment ];
  passthru.rosExecDepends = [ audio-video-recorder dynamic-tf-publisher image-view2 jsk-rosbag-tools jsk-tools jsk-topic-tools ];

  meta = {
    description = "<p>Metapackage that contains commonly used toolset for jsk-ros-pkg</p>";
    license = with lib.licenses; [ bsd3 ];
  };
}
