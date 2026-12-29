
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-flake8, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-python, ament-cmake-test, domain-coordinator, launch-testing-ament-cmake, python3Packages, rclpy, rmw-fastrtps-cpp, std-msgs }:
buildRosPackage {
  pname = "ros-humble-ros2-medkit-cmake";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/humble/ros2_medkit_cmake/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "bd77d8f9d77053f2a952901003602563692c93a81225f041f4343e4a53b5b5da";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-flake8 ament-cmake-gtest ament-cmake-pytest launch-testing-ament-cmake python3Packages.pytest rclpy rmw-fastrtps-cpp std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ ament-cmake-test domain-coordinator ];

  meta = {
    description = "Shared CMake modules for ros2_medkit packages (multi-distro compat, ccache, linting)";
    license = with lib.licenses; [ asl20 ];
  };
}
