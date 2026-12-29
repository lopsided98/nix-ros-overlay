
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, rclcpp, rcpputils }:
buildRosPackage {
  pname = "ros-humble-robotiq-test-support";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/humble/robotiq_test_support/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "58059c2f3bde212f4aec8bafde695d184fccf25f86d64c55d62225f8d3157577";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-cmake-gtest rclcpp rcpputils ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gtest ];
  passthru.rosExecDepends = [ rclcpp rcpputils ];

  meta = {
    description = "Shared gtest main for the test suites that create nodes.";
    license = with lib.licenses; [ bsd3 ];
  };
}
