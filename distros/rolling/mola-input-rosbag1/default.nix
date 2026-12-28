
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, bzip2, cli11, cmake, geometry-msgs, lz4, mola-common, mola-kernel, mrpt-libros-bridge, mrpt-maps, mrpt-obs, sensor-msgs, tf2, tf2-geometry-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-rolling-mola-input-rosbag1";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola_input_rosbag1-release/archive/release/rolling/mola_input_rosbag1/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "c24370e6a34e8690ea5925aa381c47e4a838326c9c596d5f6bb28357a561b9ef";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  propagatedBuildInputs = [ boost bzip2 cli11 geometry-msgs lz4 mola-common mola-kernel mrpt-libros-bridge mrpt-maps mrpt-obs sensor-msgs tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ geometry-msgs mola-common mola-kernel mrpt-libros-bridge mrpt-maps mrpt-obs sensor-msgs tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "MOLA DataSource from ROS1 bag files that does not need a ROS1 installation";
    license = with lib.licenses; [ bsd3 ];
  };
}
