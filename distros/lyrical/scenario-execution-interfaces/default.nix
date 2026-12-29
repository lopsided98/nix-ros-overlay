
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, builtin-interfaces, geometry-msgs, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-lyrical-scenario-execution-interfaces";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/scenario_execution-release/archive/release/lyrical/scenario_execution_interfaces/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "21c23dcf1e564c85ef08b7b10e0240b44d362bb81060ff5e9aaec6a2b3e06362";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ builtin-interfaces ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs rosidl-default-runtime ];

  meta = {
    description = "ROS2 Interfaces for Scenario Execution";
    license = with lib.licenses; [ asl20 ];
  };
}
