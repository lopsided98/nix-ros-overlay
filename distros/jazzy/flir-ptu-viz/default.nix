
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, flir-ptu-description, flir-ptu-driver, interactive-markers, joint-state-publisher, joint-state-publisher-gui, rclpy, robot-state-publisher, rviz2, sensor-msgs, visualization-msgs, xacro }:
buildRosPackage {
  pname = "ros-jazzy-flir-ptu-viz";
  version = "1.0.2-r1";

  src = fetchurl {
    url = "https://github.com/ros-drivers-gbp/flir_ptu-release/archive/release/jazzy/flir_ptu_viz/1.0.2-1.tar.gz";
    name = "1.0.2-1.tar.gz";
    sha256 = "a0daafbbfa0618118aa08c352043323bb39e1eee6e48ee669c6f2e0e0ea1ea0e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ flir-ptu-description flir-ptu-driver interactive-markers joint-state-publisher joint-state-publisher-gui rclpy robot-state-publisher rviz2 sensor-msgs visualization-msgs xacro ];

  meta = {
    description = "Launch files and RViz configs to assist with visualizing the FLIR PTUs.";
    license = with lib.licenses; [ bsd3 ];
  };
}
