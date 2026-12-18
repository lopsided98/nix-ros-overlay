
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-vendor-package }:
buildRosPackage {
  pname = "ros-lyrical-robotiq-grippers-sdk-vendor";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/lyrical/robotiq_grippers_sdk_vendor/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "59ec279123f592d430f1d3a41ab6ebd77fe2bff8470139229c152aa2101aaf16";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-vendor-package ];
  nativeBuildInputs = [ ament-cmake ament-cmake-vendor-package ];

  meta = {
    description = "Builds the Robotiq grippers C++ SDK (github.com/robotiq/robotiq-sdk, grippers/) at a pinned version, for the ROS packages that use it.";
    license = with lib.licenses; [ bsd3 mit ];
  };
}
