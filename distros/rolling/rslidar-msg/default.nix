
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, builtin-interfaces, rclcpp, rosidl-default-generators, rosidl-default-runtime, std-msgs }:
buildRosPackage {
  pname = "ros-rolling-rslidar-msg";
  version = "0.0.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rslidar_msg-release/archive/release/rolling/rslidar_msg/0.0.0-2.tar.gz";
    name = "0.0.0-2.tar.gz";
    sha256 = "e2e59b8bab16f62caed5fd0fe050fdad875d73be23bb4c2948e4d8e424bf8d88";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ builtin-interfaces rclcpp std-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ builtin-interfaces rclcpp rosidl-default-runtime std-msgs ];

  meta = {
    description = "ros msgs for the rslidar_sdk project";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
