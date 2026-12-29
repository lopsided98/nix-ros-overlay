
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, builtin-interfaces, geometry-msgs, rosidl-default-generators, rosidl-default-runtime, std-msgs, visualization-msgs }:
buildRosPackage {
  pname = "ros-lyrical-robotis-interfaces";
  version = "1.3.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotis_interfaces-release/archive/release/lyrical/robotis_interfaces/1.3.2-1.tar.gz";
    name = "1.3.2-1.tar.gz";
    sha256 = "ac113d158cab1166b25fcfade63210278cacd560f665f9a1f2181b57df851c8e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs std-msgs visualization-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs rosidl-default-runtime std-msgs visualization-msgs ];

  meta = {
    description = "Custom interfaces for ROBOTIS Physical AI Lineup.";
    license = with lib.licenses; [ asl20 ];
  };
}
