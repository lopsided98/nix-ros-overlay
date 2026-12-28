
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, example-interfaces, python3Packages, rcl-interfaces, rclpy }:
buildRosPackage {
  pname = "ros-rolling-demo-nodes-py";
  version = "0.38.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/demos-release/archive/release/rolling/demo_nodes_py/0.38.2-1.tar.gz";
    name = "0.38.2-1.tar.gz";
    sha256 = "ecbd76a97035c5ced671326a8c7b3e13ce961cb4d4a5158d6b2366ce9d053070";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  passthru.rosExecDepends = [ ament-index-python example-interfaces rcl-interfaces rclpy ];

  meta = {
    description = "Python nodes which were previously in the ros2/examples repository but are now just used for demo purposes.";
    license = with lib.licenses; [ asl20 ];
  };
}
