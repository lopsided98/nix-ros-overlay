
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, builtin-interfaces, geometry-msgs, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-jazzy-rbq-msgs";
  version = "1.2612.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rbq_ros2-release/archive/release/jazzy/rbq_msgs/1.2612.0-1.tar.gz";
    name = "1.2612.0-1.tar.gz";
    sha256 = "21f51f75b64d987ac915b7d8bade0098cc6f67916d9f27b76caccca8ab795fbd";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs sensor-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs rosidl-default-runtime sensor-msgs std-msgs ];

  meta = {
    description = "Message definitions for the RBQ quadruped robot";
    license = with lib.licenses; [ asl20 ];
  };
}
