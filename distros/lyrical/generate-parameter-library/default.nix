
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, generate-parameter-library-py, generate-parameter-library-runtime-cpp, generate-parameter-library-runtime-py }:
buildRosPackage {
  pname = "ros-lyrical-generate-parameter-library";
  version = "1.5.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/generate_parameter_library-release/archive/release/lyrical/generate_parameter_library/1.5.0-1.tar.gz";
    name = "1.5.0-1.tar.gz";
    sha256 = "097ba35499600394a0c93fba3d8bc01dcd860f754024dbf0afe5ea034fb1fc10";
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
