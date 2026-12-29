
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, glfw3, libjpeg_turbo, mrpt-common, mrpt-config, mrpt-io, mrpt-math, python3, python3Packages }:
buildRosPackage {
  pname = "ros-jazzy-mrpt-img";
  version = "3.8.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/jazzy/mrpt_img/3.8.1-1.tar.gz";
    name = "3.8.1-1.tar.gz";
    sha256 = "b22c03667a6c38e42ee2fe2c3d0cbbc8e4c281abc87f0bc1623d9bc7b89bb1a6";
  };

  buildType = "cmake";
  buildInputs = [ cmake eigen python3 python3Packages.pybind11 ];
  propagatedBuildInputs = [ glfw3 libjpeg_turbo mrpt-common mrpt-config mrpt-io mrpt-math ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ mrpt-common mrpt-config mrpt-io mrpt-math ];

  meta = {
    description = "The MRPT C++ library mrpt_img";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
