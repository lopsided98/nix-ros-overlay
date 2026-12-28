
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, assimp, cmake, eigen, ffmpeg, freeglut, freenect, glfw3, libGL, libGLU, libjpeg, libpcap, libusb1, libxrandr, libxxf86vm, mrpt-libbase, nanoflann-vendor, opencv, openni2, pkg-config, python3Packages, suitesparse, tinyxml-2, udev, wxwidgets_3_2, zlib }:
buildRosPackage {
  pname = "ros-lyrical-mrpt-libmath";
  version = "2.15.21-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_ros-release/archive/release/lyrical/mrpt_libmath/2.15.21-1.tar.gz";
    name = "2.15.21-1.tar.gz";
    sha256 = "248eae357328a3277eea9ce0287f617b4a542f5569fc95bf780765175b482dc0";
  };

  buildType = "cmake";
  buildInputs = [ assimp cmake ffmpeg freeglut freenect glfw3 libGL libGLU libjpeg libpcap libusb1 libxrandr libxxf86vm opencv opencv.cxxdev openni2 pkg-config python3Packages.pip python3Packages.pybind11 tinyxml-2 udev wxwidgets_3_2 zlib ];
  propagatedBuildInputs = [ eigen mrpt-libbase nanoflann-vendor suitesparse ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ mrpt-libbase nanoflann-vendor ];

  meta = {
    description = "Mobile Robot Programming Toolkit (MRPT) libraries (math C++ libraries).
  This package contains: mrpt-math";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
