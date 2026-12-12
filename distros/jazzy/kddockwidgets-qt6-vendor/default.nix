
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-vendor-package, ament-lint-auto, libGL, libGLU, qt6 }:
buildRosPackage {
  pname = "ros-jazzy-kddockwidgets-qt6-vendor";
  version = "2.5.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/kddockwidgets_qt6_vendor-release/archive/release/jazzy/kddockwidgets_qt6_vendor/2.5.1-1.tar.gz";
    name = "2.5.1-1.tar.gz";
    sha256 = "6de89da29091370df99a1d65974a6af51b009d22a635ab5c1d642e02c6babac1";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-vendor-package libGL libGLU qt6.qtbase qt6.qtdeclarative ];
  checkInputs = [ ament-lint-auto ];
  nativeBuildInputs = [ ament-cmake ament-cmake-vendor-package ];

  meta = {
    description = "Vendor package for KDDockWidgets.";
    license = with lib.licenses; [ asl20 gpl3Only ];
  };
}
