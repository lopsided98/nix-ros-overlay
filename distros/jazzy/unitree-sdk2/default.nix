
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, eigen, fmt, patchelf, spdlog, yaml-cpp }:
buildRosPackage {
  pname = "ros-jazzy-unitree-sdk2";
  version = "2.0.0-r2";

  src = fetchurl {
    url = "https://github.com/mqcmd196/unitree_sdk2-release/archive/release/jazzy/unitree_sdk2/2.0.0-2.tar.gz";
    name = "2.0.0-2.tar.gz";
    sha256 = "9008564a2160cddf76db0829e92d083ef2f7294d9c1b52ea6d15f6e30063da6f";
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
