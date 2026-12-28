
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, pal-urdf-utils, xacro }:
buildRosPackage {
  pname = "ros-humble-pal-hey5-description";
  version = "4.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/pal_hey5-release/archive/release/humble/pal_hey5_description/4.2.0-1.tar.gz";
    name = "4.2.0-1.tar.gz";
    sha256 = "04ffb3c764bf09b3b0f1b16b818d8bd4b3c7d2cf9ab8229a825200ce3ae90d4a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ pal-urdf-utils xacro ];

  meta = {
    description = "This package contains the description (mechanical, kinematic, visual,
    etc.) of the Hey5 hand.  The files in this package are parsed and used by
    a variety of other components.  Most users will not interact directly
    with this package.";
    license = with lib.licenses; [ asl20 ];
  };
}
