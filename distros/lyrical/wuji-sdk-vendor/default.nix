
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, udev }:
buildRosPackage {
  pname = "ros-lyrical-wuji-sdk-vendor";
  version = "2026.12.7-r1";

  src = fetchurl {
    url = "https://github.com/wuji-technology/wuji-ros2-release/archive/release/lyrical/wuji_sdk_vendor/2026.12.7-1.tar.gz";
    name = "2026.12.7-1.tar.gz";
    sha256 = "930000b04441c8538ee93284b678252d14bf653a773bfb25cab0b5951fbe6dc3";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ udev ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Vendor package for the Wuji SDK C library.";
    license = with lib.licenses; [ mit ];
  };
}
