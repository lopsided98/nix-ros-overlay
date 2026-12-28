
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3Packages, rclpy, scenario-execution, scenario-execution-interfaces, std-srvs }:
buildRosPackage {
  pname = "ros-lyrical-scenario-execution-control";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/scenario_execution-release/archive/release/lyrical/scenario_execution_control/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "01566615212a9bd8c35c8dbf8aa691c6c403fd28a5ca12cef0bfb4e528bc5808";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.pexpect rclpy ];
  passthru.rosExecDepends = [ rclpy scenario-execution scenario-execution-interfaces std-srvs ];

  meta = {
    description = "Scenario Execution Control";
    license = with lib.licenses; [ asl20 ];
  };
}
