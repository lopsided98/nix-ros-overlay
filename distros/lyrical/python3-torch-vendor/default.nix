
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, binutils, python3, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-python3-torch-vendor";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/python3_torch_vendor/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "f53e7109ae077bcc6447d0665b20de40bbdacadb4b71764904bd98998d8b85d6";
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
