
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, qc-buffer, qc-buffer-backend, rclcpp, rclcpp-components, rosidl-runtime-cpp, sensor-msgs }:
buildRosPackage {
  pname = "ros-rolling-qc-buffer-tutorial";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/qc_buffer_tutorial/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "195e60662c106c3025f371e9e2625069fc4f1940fcc9a00e72053a8164ed2ceb";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ qc-buffer rclcpp rclcpp-components rosidl-runtime-cpp sensor-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ qc-buffer qc-buffer-backend rclcpp rclcpp-components rosidl-runtime-cpp sensor-msgs ];

  meta = {
    description = "Minimal publisher/subscriber tutorial for qc_buffer_backend
  intra-process HTP-CPU zero-copy.";
    license = with lib.licenses; [ asl20 ];
  };
}
