
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, action-tutorials-interfaces, python-qt-binding, python3Packages, rclpy, rosidl-runtime-py, rqt-gui, rqt-gui-py, service-msgs, std-srvs }:
buildRosPackage {
  pname = "ros-jazzy-rqt-execution-flow";
  version = "0.2.0-r1";

  src = fetchurl {
    url = "https://github.com/nivednivu1997/rqt_execution_flow-release/archive/release/jazzy/rqt_execution_flow/0.2.0-1.tar.gz";
    name = "0.2.0-1.tar.gz";
    sha256 = "823989652444236833873b13accd3b67ca9e0d806d7dddfe74fbb6fd866b38f0";
  };

  buildType = "ament_python";
  checkInputs = [ python3Packages.pytest ];
  passthru.rosExecDepends = [ action-msgs action-tutorials-interfaces python-qt-binding rclpy rosidl-runtime-py rqt-gui rqt-gui-py service-msgs std-srvs ];

  meta = {
    description = "rqt plugin that shows ROS 2 action goals and service calls live: a nested call
    tree, an animated flow of goals, feedback, cancels, results, requests and
    responses, an event timeline, per-call statistics, slow-call flags, and record
    and slow-motion replay. Read-only: it never sends goals, cancels or service calls.";
    license = with lib.licenses; [ asl20 ];
  };
}
