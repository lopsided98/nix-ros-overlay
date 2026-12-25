
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, eigen, fmt, patchelf, spdlog, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-unitree-sdk2";
  version = "2.0.0-r3";

  src = fetchurl {
    url = "https://github.com/mqcmd196/unitree_sdk2-release/archive/release/jazzy/unitree_sdk2/2.0.0-3.tar.gz";
    name = "2.0.0-3.tar.gz";
    sha256 = "ae2bef70a3b64ecec860d8bd2c5871e93d616f4ef98931b2fbe86439fd60eaf7";
  };

  buildType = "cmake";
  buildInputs = [ cmake patchelf ];
  propagatedBuildInputs = [ boost eigen fmt spdlog yaml-cpp ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "Unitree SDK2: DDS-based communication library for Unitree robots (pre-built)";
    license = with lib.licenses; [ bsd3 ];
  };
}
