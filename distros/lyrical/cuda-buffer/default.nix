
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, _unresolved_cuda-toolkit, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, cuda-buffer-backend-msgs, rcutils, rmw, rosidl-buffer }:
buildRosPackage {
  pname = "ros-lyrical-cuda-buffer";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/cuda_buffer/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "c3d65636354b13d7aa19db775dab93d41d8f24114aca8f29ed86f47fe909041f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ _unresolved_cuda-toolkit cuda-buffer-backend-msgs rcutils rmw rosidl-buffer ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ cuda-buffer-backend-msgs rcutils rmw rosidl-buffer ];

  meta = {
    description = "CUDA-backed rosidl::Buffer storage and synchronization utilities,
  including memory pooling, CUDA IPC support, and same-host endpoint locality
  discovery for rosidl::Buffer backends.";
    license = with lib.licenses; [ asl20 ];
  };
}
