
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gen-version-h, eigen, geometry-msgs, hardware-interface, joint-limits, rclcpp, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-rcf-common";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf_common/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "c5e9e310764f6d66af4d88d0ecbe74c96692c05955ac70add94f3aa4faf7f958";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gen-version-h ];
  propagatedBuildInputs = [ eigen geometry-msgs hardware-interface joint-limits rclcpp yaml-cpp ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gen-version-h ];
  passthru.rosExecDepends = [ geometry-msgs hardware-interface joint-limits rclcpp ];

  meta = {
    description = "Utility library for the RCF control framework: math and orientation helpers, Eigen type aliases, low-pass/ramp/Kalman filters, shared-memory double buffer and YAML transmission parser.";
    license = with lib.licenses; [ asl20 ];
  };
}
