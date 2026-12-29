
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, diagnostic-msgs, lttng-tools, rcl, rclcpp, rclpy, ros2run, rosgraph-monitor-msgs, statistics-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-ros2-pulse";
  version = "0.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_pulse-release/archive/release/lyrical/ros2_pulse/0.10.0-1.tar.gz";
    name = "0.10.0-1.tar.gz";
    sha256 = "f8efa98fd2a017ea05e3662881a0e989d74e441c643cc7304fff6e4eb49b21ba";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest lttng-tools rcl rclpy ros2run std-msgs ];
  propagatedBuildInputs = [ diagnostic-msgs rclcpp rosgraph-monitor-msgs statistics-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ diagnostic-msgs rclcpp rosgraph-monitor-msgs statistics-msgs ];

  meta = {
    description = "Near-zero-overhead ROS 2 probe for per-topic message frequency and active-node liveness,
    covering both inter-process and intra-process traffic. Works on stock ROS 2 binaries via an
    LD_PRELOAD shim over the tracetools instrumentation layer: no patched rmw_implementation, no
    ROS recompile, no privileges, and no DDS traffic.";
    license = with lib.licenses; [ asl20 ];
  };
}
