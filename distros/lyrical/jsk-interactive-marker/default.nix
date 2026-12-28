
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, boost, builtin-interfaces, geometry-msgs, interactive-markers, jsk-recognition-msgs, jsk-recognition-utils, jsk-ros1-ros2-compat, jsk-rviz-plugins, launch, launch-ros, launch-testing, launch-testing-ament-cmake, rclcpp, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, rviz2, sensor-msgs, std-msgs, std-srvs, tf2, tf2-eigen, tf2-geometry-msgs, tf2-ros, tinyxml, visualization-msgs, yaml-cpp }:
buildRosPackage {
  pname = "ros-lyrical-jsk-interactive-marker";
  version = "3.0.2-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_visualization-release/archive/release/lyrical/jsk_interactive_marker/3.0.2-1.tar.gz";
    name = "3.0.2-1.tar.gz";
    sha256 = "d856c332976843e921ca881a5ca90a9d0055e58abfbb4d0e7d54a6755a81ff74";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  checkInputs = [ launch-testing launch-testing-ament-cmake rclpy ];
  propagatedBuildInputs = [ boost builtin-interfaces geometry-msgs interactive-markers jsk-recognition-msgs jsk-recognition-utils jsk-ros1-ros2-compat jsk-rviz-plugins rclcpp sensor-msgs std-msgs std-srvs tf2 tf2-eigen tf2-geometry-msgs tf2-ros tinyxml visualization-msgs yaml-cpp ];
  nativeBuildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs interactive-markers jsk-recognition-msgs jsk-recognition-utils jsk-ros1-ros2-compat jsk-rviz-plugins launch launch-ros rclcpp rosidl-default-runtime rviz2 sensor-msgs std-msgs std-srvs tf2 tf2-eigen tf2-geometry-msgs tf2-ros visualization-msgs ];

  meta = {
    description = "jsk interactive markers";
    license = with lib.licenses; [ bsd3 ];
  };
}
