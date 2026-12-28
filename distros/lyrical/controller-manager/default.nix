
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gen-version-h, ament-cmake-gmock, ament-cmake-pytest, ament-cmake-python, backward-ros, controller-interface, controller-manager-msgs, diagnostic-msgs, diagnostic-updater, example-interfaces, fmt, generate-parameter-library, hardware-interface, hardware-interface-testing, launch, launch-ros, launch-testing, launch-testing-ament-cmake, launch-testing-ros, lifecycle-msgs, pluginlib, python3Packages, rcl, rcl-interfaces, rclcpp, rclcpp-lifecycle, rclpy, realtime-tools, robot-state-publisher, ros2-control-cmake, ros2-control-test-assets, ros2param, ros2pkg, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-controller-manager";
  version = "6.14.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_control-release/archive/release/lyrical/controller_manager/6.14.0-1.tar.gz";
    name = "6.14.0-1.tar.gz";
    sha256 = "864d37d9559e0510c18090c6869ec6cfc8b434887ac3ce32962cb9ea52cb074b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gen-version-h ament-cmake-python ros2-control-cmake ];
  checkInputs = [ ament-cmake-gmock ament-cmake-pytest example-interfaces hardware-interface-testing launch-testing launch-testing-ament-cmake python3Packages.coverage robot-state-publisher ros2-control-test-assets ros2pkg ];
  propagatedBuildInputs = [ backward-ros controller-interface controller-manager-msgs diagnostic-msgs diagnostic-updater fmt generate-parameter-library hardware-interface lifecycle-msgs pluginlib python3Packages.filelock python3Packages.pyyaml rcl rcl-interfaces rclcpp rclcpp-lifecycle realtime-tools std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gen-version-h ament-cmake-python ];
  passthru.rosExecDepends = [ backward-ros controller-interface controller-manager-msgs diagnostic-msgs diagnostic-updater generate-parameter-library hardware-interface launch launch-ros launch-testing-ros lifecycle-msgs pluginlib rcl rcl-interfaces rclcpp rclcpp-lifecycle rclpy realtime-tools ros2param sensor-msgs std-msgs ];

  meta = {
    description = "The main runnable entrypoint of ros2_control and home of controller management and resource management.";
    license = with lib.licenses; [ asl20 ];
  };
}
