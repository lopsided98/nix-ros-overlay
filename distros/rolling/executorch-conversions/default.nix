
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, executorch-vendor, pluginlib, rclcpp, rclcpp-components, rosidl-runtime-cpp, tensor-msgs }:
buildRosPackage {
  pname = "ros-rolling-executorch-conversions";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/executorch_conversions/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "86cb309ef3bb6d4da9bc3e0e5821f0201631c38782a7abb0707e95ee90834605";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ executorch-vendor pluginlib rclcpp rclcpp-components rosidl-runtime-cpp tensor-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ executorch-vendor pluginlib rclcpp rclcpp-components rosidl-runtime-cpp tensor-msgs ];

  meta = {
    description = "Runtime-pluggable conversions between ExecuTorch tensors and tensor messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
