
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, binutils, python3, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-python3-torch-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/python3_torch_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "a9e7d7d41d029f1cddcb8aaef7e8e80ff6216ac201ca071b516ec87f7b74606b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python binutils python3Packages.pip ];
  checkInputs = [ ament-cmake-xmllint ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ python3 python3Packages.setuptools ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];

  meta = {
    description = "Official CPU Python Torch provider for Python Torch conversions.";
    license = with lib.licenses; [ asl20 ];
  };
}
