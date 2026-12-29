
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, cmake, geometry-msgs, gps-msgs, mrpt-img, mrpt-maps, mrpt-obs, nav-msgs, rmw, rmw-implementation, ros-environment, rosbag2-cpp, rosidl-typesupport-cpp, sensor-msgs, std-msgs, stereo-msgs, tf2, tf2-geometry-msgs }:
buildRosPackage {
  pname = "ros-lyrical-mrpt-libros-bridge";
  version = "4.3.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_ros_bridge-release/archive/release/lyrical/mrpt_libros_bridge/4.3.1-1.tar.gz";
    name = "4.3.1-1.tar.gz";
    sha256 = "bf7a325fdd2ea3fb6af76d90e6eb3bfbd3eef3a4b6ba54db5335dd90c7d1023b";
  };

  buildType = "cmake";
  buildInputs = [ ament-cmake cmake ros-environment ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ geometry-msgs gps-msgs mrpt-img mrpt-maps mrpt-obs nav-msgs rmw rmw-implementation rosbag2-cpp rosidl-typesupport-cpp sensor-msgs std-msgs stereo-msgs tf2 tf2-geometry-msgs ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ geometry-msgs gps-msgs mrpt-img mrpt-maps mrpt-obs nav-msgs rmw rmw-implementation rosbag2-cpp rosidl-typesupport-cpp sensor-msgs std-msgs stereo-msgs tf2 tf2-geometry-msgs ];

  meta = {
    description = "Mobile Robot Programming Toolkit (MRPT) ros2bridge C++ library";
    license = with lib.licenses; [ bsd3 ];
  };
}
