
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, can-msgs, diagnostic-updater, rclcpp, ros2-socketcan-msgs }:
buildRosPackage {
  pname = "ros-jazzy-off-highway-can";
  version = "1.4.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/off_highway_sensor_drivers-release/archive/release/jazzy/off_highway_can/1.4.0-1.tar.gz";
    name = "1.4.0-1.tar.gz";
    sha256 = "daddddbfd09e27d821c95032821ff05beacba177a0be6fe1f7b53b37675e225c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ can-msgs diagnostic-updater rclcpp ros2-socketcan-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ can-msgs diagnostic-updater rclcpp ros2-socketcan-msgs ];

  meta = {
    description = "The off_highway_can package";
    license = with lib.licenses; [ asl20 mit ];
  };
}
