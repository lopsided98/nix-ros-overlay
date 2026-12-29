
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-cmake-ros, ament-lint-auto, ament-lint-common, angles, backward-ros, geometry-msgs, lifecycle-msgs, nav-msgs, nav2-common, nav2-msgs, nav2-ros-common, rcl-interfaces, rclcpp, rclcpp-lifecycle, tf2, tf2-geometry-msgs, tf2-msgs, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-nav2-util";
  version = "1.5.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/navigation2-release/archive/release/lyrical/nav2_util/1.5.4-1.tar.gz";
    name = "1.5.4-1.tar.gz";
    sha256 = "14f31fdf9b43fa6f8836b31809b6f3568643e90b85b58e6a28ca9829d9ea8ed5";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake nav2-common ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-cmake-ros ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ angles backward-ros geometry-msgs lifecycle-msgs nav-msgs nav2-msgs nav2-ros-common rcl-interfaces rclcpp rclcpp-lifecycle tf2 tf2-geometry-msgs tf2-msgs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ backward-ros geometry-msgs lifecycle-msgs nav-msgs nav2-msgs nav2-ros-common rcl-interfaces rclcpp rclcpp-lifecycle tf2 tf2-geometry-msgs tf2-msgs tf2-ros ];

  meta = {
    description = "Nav2 utilities";
    license = with lib.licenses; [ asl20 bsd3 ];
  };
}
