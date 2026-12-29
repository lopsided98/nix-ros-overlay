
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-ros-core, git, lz4-cmake-module, zstd-cmake-module }:
buildRosPackage {
  pname = "ros-rolling-mcap-vendor";
  version = "0.36.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosbag2-release/archive/release/rolling/mcap_vendor/0.36.0-1.tar.gz";
    name = "0.36.0-1.tar.gz";
    sha256 = "c0ce28d4362c3ac6a653e77c1266a2b0c5e820abafe134bdce19458b6d04982d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-ros-core git ];
  propagatedBuildInputs = [ lz4-cmake-module zstd-cmake-module ];
  nativeBuildInputs = [ ament-cmake ament-cmake-ros-core git ];
  passthru.rosExecDepends = [ zstd-cmake-module ];

  meta = {
    description = "mcap vendor package";
    license = with lib.licenses; [ asl20 ];
  };
}
