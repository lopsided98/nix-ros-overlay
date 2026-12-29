
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-ros, ament-lint-auto, ament-lint-common, backward-ros, behaviortree-cpp, geometry-msgs, nav2-behavior-tree, nav2-common, nav2-msgs, nav2-ros-common, rclcpp, rclcpp-action }:
buildRosPackage {
  pname = "ros-lyrical-opennav-docking-bt";
  version = "1.5.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/navigation2-release/archive/release/lyrical/opennav_docking_bt/1.5.4-1.tar.gz";
    name = "1.5.4-1.tar.gz";
    sha256 = "e000af7b478500940796cad58d8fac89dbfaafb8ac7284b42643302e2fbe9059";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake nav2-common ];
  checkInputs = [ ament-cmake-ros ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ backward-ros behaviortree-cpp geometry-msgs nav2-behavior-tree nav2-msgs nav2-ros-common rclcpp rclcpp-action ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ backward-ros behaviortree-cpp geometry-msgs nav2-behavior-tree nav2-msgs nav2-ros-common rclcpp rclcpp-action ];

  meta = {
    description = "A set of BT nodes and XMLs for docking";
    license = with lib.licenses; [ asl20 ];
  };
}
