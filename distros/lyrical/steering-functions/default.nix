
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, ros-environment }:
buildRosPackage {
  pname = "ros-lyrical-steering-functions";
  version = "0.3.0-r4";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/steering_functions-release/archive/release/lyrical/steering_functions/0.3.0-4.tar.gz";
    name = "0.3.0-4.tar.gz";
    sha256 = "6aa134aa41dd7c5cea70553eb7246ad53ccd6546d6380004094979733568c016";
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
