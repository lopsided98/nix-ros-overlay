
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, cgal, eigen, fftw, fftwFloat, fftwLongDouble, geometry-msgs, launch, launch-ros, launch-testing, launch-testing-ament-cmake, launch-testing-ros, nav-msgs, pkg-config, python3Packages, rcl-interfaces, rclcpp, rclpy, sensor-msgs, std-srvs, tf2, tf2-geometry-msgs, tf2-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-fsm-localisation";
  version = "1.1.0-r2";

  src = fetchurl {
    url = "https://github.com/fourier-scan-matcher/fsm-localisation-release/archive/release/lyrical/fsm_localisation/1.1.0-2.tar.gz";
    name = "1.1.0-2.tar.gz";
    sha256 = "336d178764621864329acb0033026735f9183be8bebb53e3bb89d1bcea1103a9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common launch launch-ros launch-testing launch-testing-ament-cmake launch-testing-ros python3Packages.pytest rcl-interfaces rclpy tf2-msgs ];
  propagatedBuildInputs = [ cgal eigen fftw fftwFloat fftwLongDouble geometry-msgs nav-msgs pkg-config rclcpp sensor-msgs std-srvs tf2 tf2-geometry-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake pkg-config ];

  meta = {
    description = "Correspondenceless scan matching of panoramic 2D lidar scans in the frequency domain, in two modes: lidar odometry from consecutive scans, and correction of a pose estimate against an occupancy grid.";
    license = with lib.licenses; [ mit asl20 ];
  };
}
