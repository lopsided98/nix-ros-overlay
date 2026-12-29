
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, imu-complementary-filter, imu-filter-madgwick, rviz-imu-plugin }:
buildRosPackage {
  pname = "ros-lyrical-imu-tools";
  version = "2.2.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/imu_tools-release/archive/release/lyrical/imu_tools/2.2.6-1.tar.gz";
    name = "2.2.6-1.tar.gz";
    sha256 = "6b4abe4fdc654642265702026c6f2ec4c43f3b4e4255a07f37d83fa394d1d535";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ imu-complementary-filter imu-filter-madgwick rviz-imu-plugin ];

  meta = {
    description = "Various tools for IMU devices";
    license = with lib.licenses; [ bsd3 gpl3Plus ];
  };
}
