
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-cmake-python, jsk-ros1-ros2-compat, python3Packages, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-switchbot-ros";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/switchbot_ros/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "61b6be3c90eadbf50181861ae631c60a4e0477db626ec57be02f182930c168b9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  propagatedBuildInputs = [ action-msgs python3Packages.requests std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ action-msgs jsk-ros1-ros2-compat rclpy rosidl-default-runtime std-msgs ];

  meta = {
    description = "use switchbot with ros";
    license = with lib.licenses; [ bsd3 ];
  };
}
