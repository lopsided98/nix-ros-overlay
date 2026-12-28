
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-mypy, ament-cmake-ros-core, ament-lint-auto, ament-lint-common, launch, launch-ros, launch-xml, launch-yaml, rclcpp, std-msgs, tracetools-launch }:
buildRosPackage {
  pname = "ros-rolling-tracetools-launch-examples";
  version = "9.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_tracing-release/archive/release/rolling/tracetools_launch_examples/9.1.0-1.tar.gz";
    name = "9.1.0-1.tar.gz";
    sha256 = "44fdcfeb16a9a0d034684a7ce01d9d8408b19823f48787e60a9b4fd919ea6e26";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-ros-core ];
  checkInputs = [ ament-cmake-mypy ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ rclcpp std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-ros-core ];
  passthru.rosExecDepends = [ launch launch-ros launch-xml launch-yaml rclcpp std-msgs tracetools-launch ];

  meta = {
    description = "Example launch files for the tracetools_launch package.";
    license = with lib.licenses; [ asl20 ];
  };
}
