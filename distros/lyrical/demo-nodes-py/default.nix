
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, example-interfaces, python3Packages, rcl-interfaces, rclpy }:
buildRosPackage {
  pname = "ros-lyrical-demo-nodes-py";
  version = "0.37.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/demos-release/archive/release/lyrical/demo_nodes_py/0.37.11-1.tar.gz";
    name = "0.37.11-1.tar.gz";
    sha256 = "af3f29cfbdc7b2c58aa3ed34e78da3490374e054535a5cfd305e193ceaf70fea";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  passthru.rosExecDepends = [ ament-index-python example-interfaces rcl-interfaces rclpy ];

  meta = {
    description = "Python nodes which were previously in the ros2/examples repository but are now just used for demo purposes.";
    license = with lib.licenses; [ asl20 ];
  };
}
