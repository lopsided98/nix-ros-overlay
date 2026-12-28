
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, jsk-ros1-ros2-compat, rclpy, ros-environment, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-rospatlite";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/rospatlite/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "b9178f4d4672321cb3581a8720d4f472567211ab53545d08e268c3ad75dac89c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment ];
  propagatedBuildInputs = [ std-msgs ];
  nativeBuildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment ];
  passthru.rosExecDepends = [ jsk-ros1-ros2-compat rclpy std-msgs ];

  meta = {
    description = "rospatlite";
    license = with lib.licenses; [ bsd3 ];
  };
}
