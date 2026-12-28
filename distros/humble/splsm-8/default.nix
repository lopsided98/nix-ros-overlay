
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-humble-splsm-8";
  version = "2.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/r2r_spl-release/archive/release/humble/splsm_8/2.1.0-1.tar.gz";
    name = "2.1.0-1.tar.gz";
    sha256 = "52f99f0353b8158d09ba7119fda1eddcf91960c71cab82e8e9bee97a5df38a88";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rosidl-default-runtime ];

  meta = {
    description = "RoboCup Standard Platform League Standard Message V8 ROS msg";
    license = with lib.licenses; [ asl20 ];
  };
}
