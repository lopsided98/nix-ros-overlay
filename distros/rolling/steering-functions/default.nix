
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, ros-environment }:
buildRosPackage {
  pname = "ros-rolling-steering-functions";
  version = "0.3.0-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/steering_functions-release/archive/release/rolling/steering_functions/0.3.0-3.tar.gz";
    name = "0.3.0-3.tar.gz";
    sha256 = "924a8e7a673e0d39ec2306abfe51c4b959773c424ecf6c53c84eb305cacb8543";
  };

  buildType = "cmake";
  buildInputs = [ cmake ros-environment ];
  propagatedBuildInputs = [ eigen ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The steering_functions package";
    license = with lib.licenses; [ asl20 ];
  };
}
