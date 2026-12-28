
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-ros, beluga, beluga-ros, bondcpp, message-filters, rclcpp, rclcpp-components, rclcpp-lifecycle, sophus, std-srvs, tf2-ros }:
buildRosPackage {
  pname = "ros-humble-beluga-amcl";
  version = "2.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/beluga-release/archive/release/humble/beluga_amcl/2.2.0-1.tar.gz";
    name = "2.2.0-1.tar.gz";
    sha256 = "1719467ea1b235e847482285875043ce27d032f54474c0a80a59366e0571b88d";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-ros ];
  propagatedBuildInputs = [ beluga beluga-ros bondcpp message-filters rclcpp rclcpp-components rclcpp-lifecycle sophus std-srvs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ beluga beluga-ros bondcpp message-filters rclcpp rclcpp-components rclcpp-lifecycle sophus std-srvs tf2-ros ];

  meta = {
    description = "An AMCL node implementation for ROS2 using Beluga.";
    license = with lib.licenses; [ asl20 ];
  };
}
