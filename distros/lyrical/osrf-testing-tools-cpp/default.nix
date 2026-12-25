
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake }:
buildRosPackage {
  pname = "ros-lyrical-osrf-testing-tools-cpp";
  version = "2.3.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/osrf_testing_tools_cpp-release/archive/release/lyrical/osrf_testing_tools_cpp/2.3.2-1.tar.gz";
    name = "2.3.2-1.tar.gz";
    sha256 = "7cda9d6c7a85dc37d32df2b1b650d20e720d9cc93aac8e76e551f406e1e88c78";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "Testing tools for C++, and is used in various OSRF projects.";
    license = with lib.licenses; [ asl20 ];
  };
}
