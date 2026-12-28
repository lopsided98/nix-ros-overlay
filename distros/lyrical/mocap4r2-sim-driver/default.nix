
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, launch, launch-ros, launch-yaml, mocap4r2-control, mocap4r2-interfaces, mocap4r2-marker-viz, rclcpp, rclcpp-components, tf2-msgs }:
buildRosPackage {
  pname = "ros-lyrical-mocap4r2-sim-driver";
  version = "2.0.0-r1";

  src = fetchurl {
    url = "https://github.com/MOCAP4ROS2-Project/mocap4r2-release/archive/release/lyrical/mocap4r2_sim_driver/2.0.0-1.tar.gz";
    name = "2.0.0-1.tar.gz";
    sha256 = "5aa598ae0b3c499f50f49635bdf09e4a05712c0603608a6a588f33a565d07b24";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common tf2-msgs ];
  propagatedBuildInputs = [ mocap4r2-control mocap4r2-interfaces rclcpp rclcpp-components ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ launch launch-ros launch-yaml mocap4r2-control mocap4r2-interfaces mocap4r2-marker-viz rclcpp rclcpp-components ];

  meta = {
    description = "Simulated MOCAP4ROS2 system: synthetic rigid bodies and markers with noise, occlusions, dropped frames and latency";
    license = with lib.licenses; [ asl20 ];
  };
}
