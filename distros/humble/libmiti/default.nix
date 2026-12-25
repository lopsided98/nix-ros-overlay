
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, gtest, libjpeg_turbo, nlohmann_json, pkg-config }:
buildRosPackage {
  pname = "ros-humble-libmiti";
  version = "0.1.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/miti_sdk-release/archive/release/humble/libmiti/0.1.4-1.tar.gz";
    name = "0.1.4-1.tar.gz";
    sha256 = "85233af61291d27f878b78b3e61a9f4d49f2beaee5f94e1c913f2c1dae00cf6d";
  };

  buildType = "cmake";
  buildInputs = [ boost cmake nlohmann_json pkg-config ];
  checkInputs = [ gtest ];
  propagatedBuildInputs = [ libjpeg_turbo ];
  nativeBuildInputs = [ cmake pkg-config ];

  meta = {
    description = "Serves MITI over WebSocket with the MITI protocol. Plain CMake, no ROS dependency; the package.xml lets colcon and rosdep build it in a ROS workspace.";
    license = with lib.licenses; [ mit ];
  };
}
