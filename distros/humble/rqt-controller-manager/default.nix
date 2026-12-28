
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, controller-manager, controller-manager-msgs, launch-testing, launch-testing-ros, rclpy, rqt-gui, rqt-gui-py }:
buildRosPackage {
  pname = "ros-humble-rqt-controller-manager";
  version = "2.54.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_control-release/archive/release/humble/rqt_controller_manager/2.54.4-1.tar.gz";
    name = "2.54.4-1.tar.gz";
    sha256 = "b0c4db4ba331bd9a5279076bb3c1e05350ae3487bb60b5236a6b8eb567b86393";
  };

  buildType = "ament_python";
  checkInputs = [ launch-testing launch-testing-ros ];
  passthru.rosExecDepends = [ controller-manager controller-manager-msgs rclpy rqt-gui rqt-gui-py ];

  meta = {
    description = "Graphical frontend for interacting with the controller manager.";
    license = with lib.licenses; [ asl20 ];
  };
}
