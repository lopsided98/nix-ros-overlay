
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-rosidl-cmake";
  version = "5.4.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl-release/archive/release/rolling/rosidl_cmake/5.4.0-1.tar.gz";
    name = "5.4.0-1.tar.gz";
    sha256 = "6717be19de206a44cbe1d3278a6674d050870fe059bac7c51ca04fe368f72ac8";
  };

  buildType = "ament_cmake";
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-cmake python3Packages.empy ];
  nativeBuildInputs = [ ament-cmake python3Packages.empy ];

  meta = {
    description = "The CMake functionality to invoke code generation for ROS interface files.";
    license = with lib.licenses; [ asl20 ];
  };
}
