
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, pluginlib, qc-buffer, qc-buffer-backend-msgs, rcutils, rosidl-buffer-backend, rosidl-buffer-backend-registry, rosidl-runtime-cpp, rosidl-typesupport-cpp }:
buildRosPackage {
  pname = "ros-lyrical-qc-buffer-backend";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/qc_buffer_backend/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "f161b1694afd487333d4e88e0744482c2277a3073bf905565dce02aa66acaff4";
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
