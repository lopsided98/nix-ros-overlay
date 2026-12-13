
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-core, ament-cmake-export-dependencies, ament-cmake-test, git, vcs2l }:
buildRosPackage {
  pname = "ros-humble-ament-cmake-vendor-package";
  version = "1.3.16-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_cmake-release/archive/release/humble/ament_cmake_vendor_package/1.3.16-1.tar.gz";
    name = "1.3.16-1.tar.gz";
    sha256 = "dce056db20d326c88275dda027f05f3469944d2d2043406d701b56df2ee70ae9";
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
