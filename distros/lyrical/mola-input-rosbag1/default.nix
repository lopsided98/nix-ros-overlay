
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, bzip2, cli11, cmake, geometry-msgs, lz4, mola-common, mola-kernel, mrpt-libros-bridge, mrpt-maps, mrpt-obs, sensor-msgs, tf2, tf2-geometry-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-mola-input-rosbag1";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola_input_rosbag1-release/archive/release/lyrical/mola_input_rosbag1/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "9db86f7db9e52c19ea924ae1289b882c92c7c5d6a943132b3a7cfdc61e2f2461";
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
