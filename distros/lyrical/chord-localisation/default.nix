
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, eigen, fftw, fftwFloat, fftwLongDouble, geometry-msgs, launch, launch-ros, launch-testing, launch-testing-ament-cmake, launch-testing-ros, nav-msgs, pkg-config, python3Packages, rcl-interfaces, rclcpp, rclpy, sensor-msgs, std-srvs, tf2, tf2-geometry-msgs, tf2-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-chord-localisation";
  version = "1.0.0-r1";

  src = fetchurl {
    url = "https://github.com/fourier-scan-matcher/chord-localisation-release/archive/release/lyrical/chord_localisation/1.0.0-1.tar.gz";
    name = "1.0.0-1.tar.gz";
    sha256 = "d9c376548049ccc92bde08c92c2311cb9005dad79526234a78217cd42ffd9514";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake pkg-config ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common launch launch-ros launch-testing launch-testing-ament-cmake launch-testing-ros python3Packages.pytest rclpy tf2-msgs ];
  propagatedBuildInputs = [ eigen fftw fftwFloat fftwLongDouble geometry-msgs nav-msgs rcl-interfaces rclcpp sensor-msgs std-srvs tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake pkg-config ];

  meta = {
    description = "CHORD (Coarse-to-fine Harmonic Optimisation of Range Data): Correspondenceless matching of panoramic 2D lidar scans by harmonics 0 to K of the scan, jointly in x, y and heading, for lidar odometry and for correction of a pose estimate against an occupancy grid.";
    license = with lib.licenses; [ mit "CC-BY-1.0" ];
  };
}
