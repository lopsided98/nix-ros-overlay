
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-xmllint, ament-lint-auto, ament-lint-cmake, cmake, gtsam, mola-common, mola-georeferencing, mola-gtsam-factors, mola-input-rosbag1, mola-input-rosbag2, mola-kernel, mola-launcher, mola-lidar-odometry, mola-sm-loop-closure, mola-state-estimation-smoother, mola-test-datasets, mola-viz, mola-yaml, mp2p-icp, mrpt-maps, mrpt-poses, ros-environment, rosbag2-storage-mcap }:
buildRosPackage {
  pname = "ros-lyrical-mola-mapper";
  version = "0.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola_mapper-release/archive/release/lyrical/mola_mapper/0.2.0-1.tar.gz";
    name = "0.2.0-1.tar.gz";
    sha256 = "84ae0ddea1b40f1e8a3976fae95045ea5e7ef2ffbb93aa37b83b0cba94309a34";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gtest ament-cmake-xmllint cmake ros-environment ];
  checkInputs = [ ament-lint-auto ament-lint-cmake mola-test-datasets rosbag2-storage-mcap ];
  propagatedBuildInputs = [ gtsam mola-common mola-georeferencing mola-gtsam-factors mola-input-rosbag1 mola-input-rosbag2 mola-kernel mola-launcher mola-lidar-odometry mola-sm-loop-closure mola-state-estimation-smoother mola-viz mola-yaml mp2p-icp mrpt-maps mrpt-poses ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gtest cmake ];

  meta = {
    description = "Central SLAM package: online fusion of LIO/VIO/IMU/GNSS/wheels with loop closure and geo-referencing, based on MOLA and MRPT components";
    license = with lib.licenses; [ gpl3Only ];
  };
}
