
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-clang-tidy, ament-cmake-copyright, ament-cmake-gtest, ament-cmake-lint-cmake, ament-cmake-xmllint, ament-lint-auto, depthai-v3, generate-parameter-library, opencv, rclcpp, rclcpp-components, sensor-msgs, std-srvs, vision-msgs }:
buildRosPackage {
  pname = "ros-jazzy-raph-oak";
  version = "1.2.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_robot-release/archive/release/jazzy/raph_oak/1.2.2-1.tar.gz";
    name = "1.2.2-1.tar.gz";
    sha256 = "d7475140e8f92bc01454c4f3b8f651ec4e28a1929f874d44bf820fc8dbabe3f9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-clang-tidy ament-cmake-copyright ament-cmake-gtest ament-cmake-lint-cmake ament-cmake-xmllint ament-lint-auto ];
  propagatedBuildInputs = [ depthai-v3 generate-parameter-library opencv opencv.cxxdev rclcpp rclcpp-components sensor-msgs std-srvs vision-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ depthai-v3 generate-parameter-library rclcpp rclcpp-components sensor-msgs std-srvs vision-msgs ];

  meta = {
    description = "Oak camera pipeline for Raph Rover";
    license = with lib.licenses; [ mit ];
  };
}
