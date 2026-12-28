
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, pluginlib, qc-buffer, qc-buffer-backend-msgs, rcutils, rosidl-buffer-backend, rosidl-buffer-backend-registry, rosidl-runtime-cpp, rosidl-typesupport-cpp }:
buildRosPackage {
  pname = "ros-rolling-qc-buffer-backend";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/qc_buffer_backend/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "22ddb88333dc61309deef16f472d0eab5d1fb88f76ff6f70c9b3101bb3c1a19f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ pluginlib qc-buffer qc-buffer-backend-msgs rcutils rosidl-buffer-backend rosidl-buffer-backend-registry rosidl-runtime-cpp rosidl-typesupport-cpp ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ pluginlib qc-buffer qc-buffer-backend-msgs rcutils rosidl-buffer-backend rosidl-buffer-backend-registry rosidl-runtime-cpp rosidl-typesupport-cpp ];

  meta = {
    description = "Pluginlib backend for ION/dma-buf backed rosidl::Buffer transport
  on Qualcomm platforms, providing intra-process HTP-CPU zero-copy with CPU
  fallback otherwise.";
    license = with lib.licenses; [ asl20 ];
  };
}
