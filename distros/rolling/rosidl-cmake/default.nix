
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-rosidl-cmake";
  version = "5.3.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl-release/archive/release/rolling/rosidl_cmake/5.3.3-1.tar.gz";
    name = "5.3.3-1.tar.gz";
    sha256 = "b471d54e690cd4e91b676f0362620ceb60775b20b6a8972c3ad0ee19e6545b6c";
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
