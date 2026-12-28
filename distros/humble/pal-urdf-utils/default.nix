
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, realsense2-description, xacro }:
buildRosPackage {
  pname = "ros-humble-pal-urdf-utils";
  version = "2.11.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/pal_urdf_utils-release/archive/release/humble/pal_urdf_utils/2.11.1-1.tar.gz";
    name = "2.11.1-1.tar.gz";
    sha256 = "bfb953a05c91b964d2b0105e67eb3992970516cb455e59462ce11d968ae787ee";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ realsense2-description xacro ];

  meta = {
    description = "This package contains the color materials of common elements of PAL Robotics' robot.
      The files in this package are parsed and used by
      a variety of other components.  Most users will not interact directly
      with this package.";
    license = with lib.licenses; [ asl20 ];
  };
}
