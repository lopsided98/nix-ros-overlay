
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, builtin-interfaces, geometry-msgs, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-rbq-msgs";
  version = "1.2612.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rbq_ros2-release/archive/release/lyrical/rbq_msgs/1.2612.0-1.tar.gz";
    name = "1.2612.0-1.tar.gz";
    sha256 = "b3883c2f076d935f0ee0e9d8281e095ed7368f44041a2e7ec9f19408027cbdbe";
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
