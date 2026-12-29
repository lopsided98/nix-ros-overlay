
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-catch2, ament-cmake-uncrustify, cmake, nlohmann-json-schema-validator-vendor, nlohmann_json, rmf-api-msgs, rmf-task, rmf-traffic }:
buildRosPackage {
  pname = "ros-rolling-rmf-task-sequence";
  version = "2.12.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rmf_task-release/archive/release/rolling/rmf_task_sequence/2.12.1-1.tar.gz";
    name = "2.12.1-1.tar.gz";
    sha256 = "d4e88813910f6d8000f1ed4cf9b524092bc9684bf2001870c601e51bb0c36b6b";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  checkInputs = [ ament-cmake-catch2 ament-cmake-uncrustify ];
  propagatedBuildInputs = [ nlohmann-json-schema-validator-vendor nlohmann_json rmf-api-msgs rmf-task rmf-traffic ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ nlohmann-json-schema-validator-vendor rmf-api-msgs rmf-task rmf-traffic ];

  meta = {
    description = "Implementation of phase-sequence tasks for the Robotics Middleware Framework";
    license = with lib.licenses; [ asl20 ];
  };
}
