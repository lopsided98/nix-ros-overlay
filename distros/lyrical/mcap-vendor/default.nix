
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, git, lz4-cmake-module, zstd-cmake-module }:
buildRosPackage {
  pname = "ros-lyrical-mcap-vendor";
  version = "0.33.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosbag2-release/archive/release/lyrical/mcap_vendor/0.33.6-1.tar.gz";
    name = "0.33.6-1.tar.gz";
    sha256 = "19d61fdbecb3eb9ed7f8178f5e16a30565ae193fbe1afe426d7aaa5b5f7e9934";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake git ];
  propagatedBuildInputs = [ lz4-cmake-module zstd-cmake-module ];
  nativeBuildInputs = [ ament-cmake git ];
  passthru.rosExecDepends = [ zstd-cmake-module ];

  meta = {
    description = "mcap vendor package";
    license = with lib.licenses; [ asl20 ];
  };
}
