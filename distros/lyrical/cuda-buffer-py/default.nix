
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-lint-auto, ament-lint-common, cuda-buffer, cuda-buffer-backend, python3, python3Packages, rclpy, rosidl-buffer, rosidl-buffer-py, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-cuda-buffer-py";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/cuda_buffer_py/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "83cb838f61f5dc29a1ef188712155b94528d5e74402eb7201660d7a22c63ab5f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python python3 python3Packages.pybind11 ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common rclpy sensor-msgs ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit cuda-buffer rosidl-buffer rosidl-buffer-py ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ cuda-buffer cuda-buffer-backend rosidl-buffer rosidl-buffer-py ];

  meta = {
    description = "Python bindings for creating CUDA-backed rosidl buffers for rclpy.";
    license = with lib.licenses; [ asl20 ];
  };
}
