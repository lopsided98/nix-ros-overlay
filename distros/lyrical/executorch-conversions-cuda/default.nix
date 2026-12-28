
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-cppcheck, ament-cmake-gtest, ament-cmake-ros, ament-lint-auto, ament-lint-common, cuda-buffer, cuda-buffer-backend, executorch-conversions, executorch-conversions-cpu, executorch-cuda-vendor, launch-ros, launch-testing, launch-testing-ament-cmake, pluginlib, python3Packages, rmw-fastrtps-cpp }:
buildRosPackage {
  pname = "ros-lyrical-executorch-conversions-cuda";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/executorch_conversions_cuda/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "d4865c1bd758d02fd4d9958c39e72f6ccd716fbe63652fb37b6892461d13c536";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-cppcheck ament-cmake-gtest ament-cmake-ros ament-lint-auto ament-lint-common launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rmw-fastrtps-cpp ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit cuda-buffer executorch-conversions executorch-cuda-vendor pluginlib ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ cuda-buffer cuda-buffer-backend executorch-conversions executorch-conversions-cpu executorch-cuda-vendor pluginlib ];

  meta = {
    description = "CUDA plugin for the ExecuTorch conversion registry.";
    license = with lib.licenses; [ asl20 ];
  };
}
