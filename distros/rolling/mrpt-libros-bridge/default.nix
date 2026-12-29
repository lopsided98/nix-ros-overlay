
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, cmake, geometry-msgs, gps-msgs, mrpt-img, mrpt-maps, mrpt-obs, nav-msgs, rmw, rmw-implementation, ros-environment, rosbag2-cpp, rosidl-typesupport-cpp, sensor-msgs, std-msgs, stereo-msgs, tf2, tf2-geometry-msgs }:
buildRosPackage {
  pname = "ros-rolling-mrpt-libros-bridge";
  version = "4.3.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_ros_bridge-release/archive/release/rolling/mrpt_libros_bridge/4.3.1-1.tar.gz";
    name = "4.3.1-1.tar.gz";
    sha256 = "8f99318b036e80eb38844edbefa83b8ada30fa3c41842dd8ec1c68095b07fee9";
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
