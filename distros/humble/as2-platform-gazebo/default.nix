
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, as2-core, as2-gazebo-assets, as2-msgs, geometry-msgs, rclcpp }:
buildRosPackage {
  pname = "ros-humble-as2-platform-gazebo";
  version = "1.1.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/aerostack2-release/archive/release/humble/as2_platform_gazebo/1.1.3-1.tar.gz";
    name = "1.1.3-1.tar.gz";
    sha256 = "61d7a5f7e835970eb299b42aa8babb7aaec66c39615537236da529bdc23e6139";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ as2-core as2-gazebo-assets as2-msgs geometry-msgs rclcpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ as2-core as2-gazebo-assets as2-msgs geometry-msgs rclcpp ];

  meta = {
    description = "Package to communicate Gazebo Simulator with Aerostack2 framework";
    license = with lib.licenses; [ bsd3 ];
  };
}
