
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, diagnostic-updater, fadecandy-msgs, libusb1, pkg-config, rclcpp, rclpy }:
buildRosPackage {
  pname = "ros-lyrical-fadecandy-driver";
  version = "1.0.3-r1";

  src = fetchurl {
    url = "https://github.com/eurogroep/fadecandy_ros-release/archive/release/lyrical/fadecandy_driver/1.0.3-1.tar.gz";
    name = "1.0.3-1.tar.gz";
    sha256 = "0c30bda62a64f3e12bb3f933a7f2e59a9dfa9b7c7611fe28b76e3a6ba0b6aec4";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake pkg-config ];
  checkInputs = [ rclpy ];
  propagatedBuildInputs = [ diagnostic-updater fadecandy-msgs libusb1 rclcpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ diagnostic-updater fadecandy-msgs rclcpp ];

  meta = {
    description = "ROS driver for fadecandy LED controllers";
    license = with lib.licenses; [ asl20 ];
  };
}
