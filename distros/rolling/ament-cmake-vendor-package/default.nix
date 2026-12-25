
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-core, ament-cmake-export-dependencies, ament-cmake-test, git, vcs2l }:
buildRosPackage {
  pname = "ros-rolling-ament-cmake-vendor-package";
  version = "2.9.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_cmake-release/archive/release/rolling/ament_cmake_vendor_package/2.9.4-1.tar.gz";
    name = "2.9.4-1.tar.gz";
    sha256 = "0a032684a5f12cc60fc2c96b68bd281149a0a61a16af3b812c8e374aba044726";
  };

  buildType = "ament_cmake";
  checkInputs = [ ament-cmake-test ];
  propagatedBuildInputs = [ ament-cmake-core ament-cmake-export-dependencies git vcs2l ];
  nativeBuildInputs = [ ament-cmake-core ament-cmake-export-dependencies git vcs2l ];

  meta = {
    description = "Macros for maintaining a 'vendor' package.";
    license = with lib.licenses; [ asl20 ];
  };
}
