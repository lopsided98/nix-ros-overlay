
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-vendor-package, git, glfw3, patchelf, pkg-config }:
buildRosPackage {
  pname = "ros-lyrical-mujoco-vendor";
  version = "0.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mujoco_vendor-release/archive/release/lyrical/mujoco_vendor/0.1.3-1.tar.gz";
    name = "0.1.3-1.tar.gz";
    sha256 = "bf6c9a6df316549ba01c8a64749ed37403e7019a3a1bb491bf5d810ffcdbe371";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-vendor-package git glfw3 patchelf pkg-config ];
  nativeBuildInputs = [ ament-cmake ament-cmake-vendor-package git patchelf ];

  meta = {
    description = "Vendor package for MuJoCo simulator of version 4.2.0";
    license = with lib.licenses; [ asl20 ];
  };
}
