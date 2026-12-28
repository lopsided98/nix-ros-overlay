
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-ros, ament-lint-auto, ament-lint-common, asio, asio-cmake-module, diagnostic-updater, off-highway-premium-radar-sample-msgs, pcl, pcl-conversions, rclcpp, rclcpp-components, sensor-msgs, std-msgs, tf2, tf2-geometry-msgs }:
buildRosPackage {
  pname = "ros-rolling-off-highway-premium-radar-sample";
  version = "1.4.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/off_highway_sensor_drivers-release/archive/release/rolling/off_highway_premium_radar_sample/1.4.0-1.tar.gz";
    name = "1.4.0-1.tar.gz";
    sha256 = "452c5f34f65bc43b30028d5a8912e8828affec51d5f9021418aab25d54b9b388";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake asio-cmake-module pcl-conversions ];
  checkInputs = [ ament-cmake-ros ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ asio diagnostic-updater off-highway-premium-radar-sample-msgs pcl rclcpp rclcpp-components sensor-msgs std-msgs tf2 tf2-geometry-msgs ];
  nativeBuildInputs = [ ament-cmake asio-cmake-module ];
  passthru.rosExecDepends = [ diagnostic-updater off-highway-premium-radar-sample-msgs rclcpp rclcpp-components sensor-msgs std-msgs tf2 tf2-geometry-msgs ];

  meta = {
    description = "The off_highway_premium_radar_sample package";
    license = with lib.licenses; [ asl20 ];
  };
}
