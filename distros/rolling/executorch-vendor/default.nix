
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, binutils }:
buildRosPackage {
  pname = "ros-rolling-executorch-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/executorch_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "511a1ac3365417f05564442155b4cbb765b8d7617076831abe08d27d881355ad";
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
