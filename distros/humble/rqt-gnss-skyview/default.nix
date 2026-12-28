
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, class-loader, gps-msgs, launch, launch-ros, pluginlib, qt-gui-cpp, qt5or6, rclcpp, rqt-gui, rqt-gui-cpp }:
buildRosPackage {
  pname = "ros-humble-rqt-gnss-skyview";
  version = "4.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/gps_umd-release/archive/release/humble/rqt_gnss_skyview/4.1.0-1.tar.gz";
    name = "4.1.0-1.tar.gz";
    sha256 = "7b4e2854511c5def081ea2720f23b72f89d08de0ad2b8694b34307504cbd41ef";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common class-loader ];
  propagatedBuildInputs = [ gps-msgs pluginlib qt-gui-cpp qt5or6.qtbase rclcpp rqt-gui rqt-gui-cpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ gps-msgs launch launch-ros pluginlib qt-gui-cpp rclcpp rqt-gui rqt-gui-cpp ];

  meta = {
    description = "C++ rqt GUI plugin visualizing GNSS satellite skyview, SNR, and status from
    gps_msgs/GPSFix and gps_msgs/GPSStatus messages";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
