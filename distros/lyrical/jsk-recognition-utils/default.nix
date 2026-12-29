
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, boost, eigen, geometry-msgs, image-geometry, jsk-recognition-msgs, jsoncpp, opencv, pcl, pcl-conversions, pcl-msgs, python3Packages, rclcpp, ros-environment, sensor-msgs, std-msgs, visualization-msgs, yaml-cpp }:
buildRosPackage {
  pname = "ros-lyrical-jsk-recognition-utils";
  version = "2.0.1-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_recognition-release/archive/release/lyrical/jsk_recognition_utils/2.0.1-1.tar.gz";
    name = "2.0.1-1.tar.gz";
    sha256 = "cfbdfce20dff544ac85702abe1b9097462da691aca852681e06732eb6dde0a83";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake python3Packages.cython python3Packages.setuptools ros-environment ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ boost eigen geometry-msgs image-geometry jsk-recognition-msgs jsoncpp opencv opencv.cxxdev pcl pcl-conversions pcl-msgs python3Packages.scikit-image python3Packages.shapely rclcpp sensor-msgs std-msgs visualization-msgs yaml-cpp ];
  nativeBuildInputs = [ ament-cmake python3Packages.setuptools ];
  passthru.rosExecDepends = [ geometry-msgs image-geometry jsk-recognition-msgs pcl-conversions pcl-msgs rclcpp sensor-msgs std-msgs visualization-msgs ];

  meta = {
    description = "C++ library about sensor model, geometrical modeling and perception.";
    license = with lib.licenses; [ bsd3 mit asl20 ];
  };
}
