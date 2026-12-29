
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, generate-parameter-library-py, generate-parameter-library-runtime-cpp, generate-parameter-library-runtime-py }:
buildRosPackage {
  pname = "ros-rolling-generate-parameter-library";
  version = "1.5.0-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/generate_parameter_library-release/archive/release/rolling/generate_parameter_library/1.5.0-2.tar.gz";
    name = "1.5.0-2.tar.gz";
    sha256 = "3e18f8b74328cd5683d88eea1541da31a67fd9a0e1bdd330d835798aa76350f7";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  propagatedBuildInputs = [ generate-parameter-library-py generate-parameter-library-runtime-cpp ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python generate-parameter-library-py ];
  passthru.rosExecDepends = [ generate-parameter-library-runtime-cpp generate-parameter-library-runtime-py ];

  meta = {
    description = "CMake to generate ROS parameter library.";
    license = with lib.licenses; [ bsd3 ];
  };
}
