
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, easynav-common, nav-msgs }:
buildRosPackage {
  pname = "ros-jazzy-easynav-simple-common";
  version = "0.5.1-r1";

  src = fetchurl {
    url = "https://github.com/EasyNavigation/easynav_plugins-release/archive/release/jazzy/easynav_simple_common/0.5.1-1.tar.gz";
    name = "0.5.1-1.tar.gz";
    sha256 = "68fb6f40fb739c2c044324e3d6960368737e75ef0b11494d7569f9e8d0eadd26";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ easynav-common nav-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ easynav-common nav-msgs ];

  meta = {
    description = "Easy Navigation: Simple Common package.";
    license = with lib.licenses; [ asl20 ];
  };
}
