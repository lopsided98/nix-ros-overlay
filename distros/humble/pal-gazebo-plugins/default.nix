
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, ament-lint-common, control-toolbox, gazebo-dev, gazebo-msgs, gazebo-ros, nav-msgs, rclcpp, std-msgs, tf2-geometry-msgs }:
buildRosPackage {
  pname = "ros-humble-pal-gazebo-plugins";
  version = "4.1.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/pal_gazebo_plugins-release/archive/release/humble/pal_gazebo_plugins/4.1.1-1.tar.gz";
    name = "4.1.1-1.tar.gz";
    sha256 = "d9edf38dc2530cadebae019a468bb429edc21f9bfeef8ba6a04a4d90c1b96bf6";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ control-toolbox gazebo-dev gazebo-msgs gazebo-ros nav-msgs rclcpp std-msgs tf2-geometry-msgs ];
  nativeBuildInputs = [ ament-cmake-auto ];
  passthru.rosExecDepends = [ control-toolbox gazebo-dev gazebo-msgs gazebo-ros nav-msgs rclcpp std-msgs tf2-geometry-msgs ];

  meta = {
    description = "Robot-independent Gazebo plugins used by PAL Robotics.";
    license = with lib.licenses; [ asl20 ];
  };
}
