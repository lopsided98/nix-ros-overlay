
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-cppcheck, ament-cmake-gtest, ament-cmake-ros, ament-lint-auto, ament-lint-common, cuda-buffer, cuda-buffer-backend, launch-ros, launch-testing, launch-testing-ament-cmake, libtorch-cuda-vendor, pluginlib, python3Packages, rmw-fastrtps-cpp, torch-conversions, torch-conversions-cpu }:
buildRosPackage {
  pname = "ros-lyrical-torch-conversions-cuda";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/torch_conversions_cuda/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "10fd6c37953bc421e8b3b3c09e07e2461513687c770e52de129f0352d2fdb1e6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-cppcheck ament-cmake-gtest ament-cmake-ros ament-lint-auto ament-lint-common launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rmw-fastrtps-cpp torch-conversions-cpu ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit cuda-buffer libtorch-cuda-vendor pluginlib torch-conversions ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ cuda-buffer cuda-buffer-backend libtorch-cuda-vendor pluginlib torch-conversions ];

  meta = {
    description = "CUDA plugin for the Torch conversion registry.";
    license = with lib.licenses; [ asl20 ];
  };
}
