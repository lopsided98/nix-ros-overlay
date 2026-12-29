
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, libtorch-vendor, pluginlib, rclcpp, rclcpp-components, rosidl-runtime-cpp, tensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-torch-conversions";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/torch_conversions/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "fb7b7f4f2248a8426718df20e2aec2ce36dee46ff751feb1b9b903a58fd8b378";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ libtorch-vendor pluginlib rclcpp rclcpp-components rosidl-runtime-cpp tensor-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ libtorch-vendor pluginlib rclcpp rclcpp-components rosidl-runtime-cpp tensor-msgs ];

  meta = {
    description = "Runtime-pluggable conversions between at::Tensor and tensor messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
