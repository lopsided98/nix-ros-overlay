
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, gtest, libjpeg_turbo, nlohmann_json, pkg-config }:
buildRosPackage {
  pname = "ros-jazzy-libmiti";
  version = "0.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/miti_sdk-release/archive/release/jazzy/libmiti/0.1.3-1.tar.gz";
    name = "0.1.3-1.tar.gz";
    sha256 = "a53288a73f49a3d23d4ff64befda70d62dc92ceffbcb21d7fa2e017dc9eac4b6";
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
