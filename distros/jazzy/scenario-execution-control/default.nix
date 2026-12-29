
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, python3Packages, rclpy, scenario-execution, scenario-execution-interfaces, std-srvs }:
buildRosPackage {
  pname = "ros-jazzy-scenario-execution-control";
  version = "1.10.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/scenario_execution-release/archive/release/jazzy/scenario_execution_control/1.10.0-1.tar.gz";
    name = "1.10.0-1.tar.gz";
    sha256 = "01a7818476d02a2c3d67ea4b854631b8416b5d574a91a41f818f10d76ee4c2e7";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.pexpect rclpy ];
  passthru.rosExecDepends = [ rclpy scenario-execution scenario-execution-interfaces std-srvs ];

  meta = {
    description = "Scenario Execution Control";
    license = with lib.licenses; [ asl20 ];
  };
}
