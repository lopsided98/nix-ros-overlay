
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, glfw3, libGL, libGLU, libxrandr, libxxf86vm, mrpt-common, mrpt-opengl, python3, python3Packages, qt5, wxwidgets_3_2, xorg-server }:
buildRosPackage {
  pname = "ros-rolling-mrpt-gui";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/rolling/mrpt_gui/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "d6202d57f0e1862ce0c0f5f4253a7fb46d623f61738e61d455944e913f60f944";
  };

  buildType = "cmake";
  buildInputs = [ cmake python3 python3Packages.pybind11 ];
  checkInputs = [ xorg-server ];
  propagatedBuildInputs = [ eigen glfw3 libGL libGLU libxrandr libxxf86vm mrpt-common mrpt-opengl qt5.qtbase wxwidgets_3_2 ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The MRPT C++ library mrpt_gui";
    license = with lib.licenses; [ bsd3 ];
  };
}
