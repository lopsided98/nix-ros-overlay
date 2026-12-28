
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, rclcpp, rcpputils }:
buildRosPackage {
  pname = "ros-rolling-robotiq-test-support";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/rolling/robotiq_test_support/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "fd51555d2ad15476b42ce29ed9dd5e6f46fc2f3b9c72353981db3fceec1ae081";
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
