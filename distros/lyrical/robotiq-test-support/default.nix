
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, rclcpp, rcpputils }:
buildRosPackage {
  pname = "ros-lyrical-robotiq-test-support";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/lyrical/robotiq_test_support/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "987d3d496fd710100673ebc89799841c83e7bb5af9aa62e9de57b9d2a8969d1c";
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
