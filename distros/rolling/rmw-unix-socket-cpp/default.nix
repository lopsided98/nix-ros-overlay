
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, fastcdr, rcpputils, rcutils, rmw, rosidl-runtime-c, rosidl-typesupport-cpp, rosidl-typesupport-fastrtps-c, rosidl-typesupport-fastrtps-cpp, test-msgs, tracetools }:
buildRosPackage {
  pname = "ros-rolling-rmw-unix-socket-cpp";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rmw_unix_socket_cpp-release/archive/release/rolling/rmw_unix_socket_cpp/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "f98b779593f54c53cfb018c2bec6024fbf4b2c44f53820d231479cd3bcf2ccaa";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest rosidl-typesupport-cpp test-msgs ];
  propagatedBuildInputs = [ fastcdr rcpputils rcutils rmw rosidl-runtime-c rosidl-typesupport-fastrtps-c rosidl-typesupport-fastrtps-cpp tracetools ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ fastcdr rcpputils rcutils rmw rosidl-runtime-c rosidl-typesupport-fastrtps-c rosidl-typesupport-fastrtps-cpp tracetools ];

  meta = {
    description = "Lightweight RMW implementation for ROS 2 using Unix domain sockets.
    Designed for localhost-only communication with minimal resource usage.";
    license = with lib.licenses; [ asl20 ];
  };
}
