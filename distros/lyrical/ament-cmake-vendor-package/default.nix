
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-core, ament-cmake-export-dependencies, ament-cmake-test, git, vcs2l }:
buildRosPackage {
  pname = "ros-lyrical-ament-cmake-vendor-package";
  version = "2.8.10-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_cmake-release/archive/release/lyrical/ament_cmake_vendor_package/2.8.10-1.tar.gz";
    name = "2.8.10-1.tar.gz";
    sha256 = "cbba028043f751e860468a90eaab360f61adf8e02b07feed978637dcdf583730";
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
