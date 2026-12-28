
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-lint-auto, ament-lint-common, binutils, executorch-vendor }:
buildRosPackage {
  pname = "ros-rolling-executorch-cuda-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/executorch_cuda_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "6b4e2f14d99017b3cb90f773ce990f0a97ddac82fd3b78edd10242bbd43386cc";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake binutils ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit executorch-vendor ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ executorch-vendor ];

  meta = {
    description = "ExecuTorch 1.6 C++ runtime with its CUDA backend, reused from an installed wheel or taken from the pinned PyPI wheel.";
    license = with lib.licenses; [ asl20 bsd3 bsd2 mit mpl20 boost zlib "NCSA" "NVIDIA-CUDA-EULA" ];
  };
}
