
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-core, ament-cmake-export-dependencies, ament-cmake-test, git, vcs2l }:
buildRosPackage {
  pname = "ros-jazzy-ament-cmake-vendor-package";
  version = "2.5.8-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_cmake-release/archive/release/jazzy/ament_cmake_vendor_package/2.5.8-1.tar.gz";
    name = "2.5.8-1.tar.gz";
    sha256 = "b89107cc626c2f5e1177c224adad8ef148ceb632aa71171c80f9db27f31733f9";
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
