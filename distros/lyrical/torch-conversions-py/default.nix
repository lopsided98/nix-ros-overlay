
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-index-python, ament-lint-auto, ament-lint-common, python3, python3-torch-vendor, python3Packages, rclpy, rosidl-buffer-py, tensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-torch-conversions-py";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/torch_conversions_py/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "32ddd4b96e871275779751981635a9a038965fc24f11e67a0e033f658a544c72";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python python3 python3Packages.pybind11 ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ ament-index-python python3-torch-vendor rclpy rosidl-buffer-py tensor-msgs ];

  meta = {
    description = "Runtime-pluggable conversions between torch.Tensor and tensor messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
