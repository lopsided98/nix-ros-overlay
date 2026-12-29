
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, rosbag2-storage-mcap, rosbag2-storage-sqlite3 }:
buildRosPackage {
  pname = "ros-lyrical-rosbag2-storage-default-plugins";
  version = "0.33.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosbag2-release/archive/release/lyrical/rosbag2_storage_default_plugins/0.33.6-1.tar.gz";
    name = "0.33.6-1.tar.gz";
    sha256 = "3914bdf65458ed8d42cd90e78bce7f8b11faa303ceda53023e62067fa35926ed";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rosbag2-storage-mcap rosbag2-storage-sqlite3 ];

  meta = {
    description = "Intermediate metapackage to point at default storage plugin(s) for rosbag2";
    license = with lib.licenses; [ asl20 ];
  };
}
