
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-lint-auto, ament-lint-common, geometry-msgs, rosidl-default-generators, rosidl-default-runtime, rosidl-runtime-py, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-wuji-msgs";
  version = "2026.12.7-r1";

  src = fetchurl {
    url = "https://github.com/wuji-technology/wuji-ros2-release/archive/release/lyrical/wuji_msgs/2026.12.7-1.tar.gz";
    name = "2026.12.7-1.tar.gz";
    sha256 = "85f0c70acc06547b32665cebcd9e6c0a1827552dd4e25e4fb71c48f8ba6b376b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common rosidl-runtime-py ];
  propagatedBuildInputs = [ geometry-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ geometry-msgs rosidl-default-runtime std-msgs ];

  meta = {
    description = "ROS 2 messages and services for Wuji devices.";
    license = with lib.licenses; [ mit ];
  };
}
