
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, qc-buffer-backend-msgs, rcutils, rmw, rosidl-buffer }:
buildRosPackage {
  pname = "ros-rolling-qc-buffer";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/qc_buffer/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "a3be506c00c9a9e0f024d52edaf4acdde9a65b2d2f3d863c5ed16bdd997e48c4";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ qc-buffer-backend-msgs rcutils rmw rosidl-buffer ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ qc-buffer-backend-msgs rcutils rmw rosidl-buffer ];

  meta = {
    description = "ION/dma-buf backed rosidl::Buffer storage for Qualcomm platforms,
  providing CPU-accessible memory that can be shared zero-copy with the HTP
  via a dma-buf fd.";
    license = with lib.licenses; [ asl20 ];
  };
}
