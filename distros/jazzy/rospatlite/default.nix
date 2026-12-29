
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, jsk-ros1-ros2-compat, rclpy, ros-environment, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-rospatlite";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/rospatlite/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "8bc6911501a6852f8f3bf870c781c33dad7d02035c928d6c86663fd3cb397807";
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
