
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, geometry-msgs, jsk-ros1-ros2-compat, launch-ros, launch-testing, launch-testing-ament-cmake, rclpy, ros-environment, rosidl-default-generators, rosidl-default-runtime, std-msgs, tf-transformations, tf2-ros, tf2-ros-py }:
buildRosPackage {
  pname = "ros-rolling-dynamic-tf-publisher";
  version = "3.0.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/jsk_common-release/archive/release/rolling/dynamic_tf_publisher/3.0.6-1.tar.gz";
    name = "3.0.6-1.tar.gz";
    sha256 = "ac21c3c1b4348437b64894f23110491121ac84ac90fbf16eb664ae1240ee8407";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  checkInputs = [ launch-ros launch-testing launch-testing-ament-cmake ];
  propagatedBuildInputs = [ geometry-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake jsk-ros1-ros2-compat ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ geometry-msgs jsk-ros1-ros2-compat rclpy rosidl-default-runtime std-msgs tf-transformations tf2-ros tf2-ros-py ];

  meta = {
    description = "dynamically set the tf trensformation";
    license = with lib.licenses; [ bsd3 ];
  };
}
