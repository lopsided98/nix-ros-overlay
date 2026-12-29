
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, rclcpp, sensor-msgs }:
buildRosPackage {
  pname = "ros-jazzy-ess-imu-driver2";
  version = "2.0.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ess_imu_driver2-release/archive/release/jazzy/ess_imu_driver2/2.0.4-1.tar.gz";
    name = "2.0.4-1.tar.gz";
    sha256 = "acffc144805d7f7f2e469fdebb26d0b5892189cc3c5f46b5a63616c72fe06805";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ rclcpp sensor-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rclcpp sensor-msgs ];

  meta = {
    description = "ROS2 package for Epson IMU using C++ wrapper around Linux C driver";
    license = with lib.licenses; [ bsd3 publicDomain ];
  };
}
