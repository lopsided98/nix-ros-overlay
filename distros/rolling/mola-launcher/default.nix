
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pep257, ament-cmake-xmllint, ament-lint-auto, cli11, cmake, mola-kernel, mrpt-core, onetbb, ros-environment }:
buildRosPackage {
  pname = "ros-rolling-mola-launcher";
  version = "3.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/rolling/mola_launcher/3.8.0-1.tar.gz";
    name = "3.8.0-1.tar.gz";
    sha256 = "2b98a9c6b398df59e8fbd3b6c872057a66db22a225276979e365352e30e4440e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gtest cmake ros-environment ];
  checkInputs = [ ament-cmake-pep257 ament-cmake-xmllint ament-lint-auto ];
  propagatedBuildInputs = [ cli11 mola-kernel mrpt-core onetbb ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gtest cmake ];
  passthru.rosExecDepends = [ mola-kernel mrpt-core ];

  meta = {
    description = "Launcher app for MOLA systems";
    license = with lib.licenses; [ gpl3Only ];
  };
}
