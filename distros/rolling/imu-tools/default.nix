
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, imu-complementary-filter, imu-filter-madgwick, rviz-imu-plugin }:
buildRosPackage {
  pname = "ros-rolling-imu-tools";
  version = "2.2.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/imu_tools-release/archive/release/rolling/imu_tools/2.2.6-1.tar.gz";
    name = "2.2.6-1.tar.gz";
    sha256 = "300a53c7951efc9fb5c0ab471f66b3bac5440fb99fe64739fdcda1fc1624670f";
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
