
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-catch2, cmake, eigen, nlohmann_json, rmf-battery, rmf-traffic, rmf-utils }:
buildRosPackage {
  pname = "ros-rolling-rmf-task";
  version = "2.12.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rmf_task-release/archive/release/rolling/rmf_task/2.12.1-1.tar.gz";
    name = "2.12.1-1.tar.gz";
    sha256 = "c8c8e24245d5f88d4fc0f382761bd076f055d6458d428552416b7d77793b3ddb";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  checkInputs = [ ament-cmake-catch2 ];
  propagatedBuildInputs = [ eigen nlohmann_json rmf-battery rmf-traffic rmf-utils ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ rmf-battery rmf-traffic rmf-utils ];

  meta = {
    description = "Package for managing tasks in the Robotics Middleware Framework";
    license = with lib.licenses; [ asl20 ];
  };
}
