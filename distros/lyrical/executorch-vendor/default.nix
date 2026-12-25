
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, binutils }:
buildRosPackage {
  pname = "ros-lyrical-executorch-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/executorch_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "a99b3b6d5388772b189243acb0fe2170f098ea7f8764c68f5aa171a23a62e0cf";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake binutils ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "ExecuTorch 1.6 C++ runtime for the CPU, reused from an installed wheel or taken from the pinned CPU wheel.";
    license = with lib.licenses; [ asl20 bsd3 bsd2 mit mpl20 boost zlib "NCSA" ];
  };
}
