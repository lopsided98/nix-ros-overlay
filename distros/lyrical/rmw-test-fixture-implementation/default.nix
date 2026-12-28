
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-ros-core, ament-lint-auto, ament-lint-common, python3, rcpputils, rcutils, rmw, rmw-implementation, rmw-implementation-cmake, rmw-test-fixture, rpyutils }:
buildRosPackage {
  pname = "ros-lyrical-rmw-test-fixture-implementation";
  version = "0.15.8-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_cmake_ros-release/archive/release/lyrical/rmw_test_fixture_implementation/0.15.8-1.tar.gz";
    name = "0.15.8-1.tar.gz";
    sha256 = "cc320dd52385ae905a5f2040649c898616d4eadb608bfc8074acdaba864fc53d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-ros-core python3 rmw-implementation rmw-implementation-cmake ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ rcpputils rcutils rmw rmw-test-fixture ];
  nativeBuildInputs = [ ament-cmake ament-cmake-ros-core ];
  passthru.rosExecDepends = [ rcpputils rcutils rmw rmw-test-fixture rpyutils ];

  meta = {
    description = "Tools for isolating ROS environments at the RMW layer";
    license = with lib.licenses; [ asl20 ];
  };
}
