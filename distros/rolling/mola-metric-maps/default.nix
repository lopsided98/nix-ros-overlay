
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, cli11, cmake, eigen, mola-common, mola-test-datasets, mp2p-icp, mrpt-maps, mrpt-viz, nanoflann-vendor, onetbb, python3, python3Packages, ros-environment }:
buildRosPackage {
  pname = "ros-rolling-mola-metric-maps";
  version = "3.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/rolling/mola_metric_maps/3.7.0-1.tar.gz";
    name = "3.7.0-1.tar.gz";
    sha256 = "bdc43dedac28ae36b87476c858edc1f496f078ddda6b9634631c415e08972c45";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gtest ament-cmake-xmllint cmake eigen python3 python3Packages.pybind11 ros-environment ];
  checkInputs = [ ament-lint-auto ament-lint-common mola-test-datasets python3Packages.pytest ];
  propagatedBuildInputs = [ cli11 mola-common mp2p-icp mrpt-maps mrpt-viz nanoflann-vendor onetbb python3Packages.numpy ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gtest cmake ];

  meta = {
    description = "Advanced metric map classes, using the generic `mrpt::maps::CMetricMap` interface, for use in other MOLA odometry and SLAM modules.";
    license = with lib.licenses; [ gpl3Only ];
  };
}
