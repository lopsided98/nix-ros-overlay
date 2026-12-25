
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, gtest, libjpeg_turbo, nlohmann_json, pkg-config }:
buildRosPackage {
  pname = "ros-jazzy-libmiti";
  version = "0.1.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/miti_sdk-release/archive/release/jazzy/libmiti/0.1.4-1.tar.gz";
    name = "0.1.4-1.tar.gz";
    sha256 = "ddd49c751069f7af63545da30e08fcf6a495a53cde82dd4423b4007be9c821fc";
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
