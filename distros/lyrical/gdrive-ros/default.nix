
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-lyrical-gdrive-ros";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/gdrive_ros/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "746e4eb7dc9a30884d218055ebf0bdbe89fdd3c79a8a87e339222cb9f0c10819";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ jsk-ros1-ros2-compat rclpy rosidl-default-runtime ];

  meta = {
    description = "Google drive upload and download package";
    license = with lib.licenses; [ bsd3 ];
  };
}
