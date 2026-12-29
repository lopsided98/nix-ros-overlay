
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-index-python, ament-pep257, ament-xmllint, composition-interfaces, launch, lifecycle-msgs, python3Packages, rclpy }:
buildRosPackage {
  pname = "ros-lyrical-launch-ros";
  version = "0.29.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/launch_ros-release/archive/release/lyrical/launch_ros/0.29.11-1.tar.gz";
    name = "0.29.11-1.tar.gz";
    sha256 = "5099cc61cfdcd980fdeb311897c645b35c9e905f5c697198a997d781dc0f8ebe";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.osrf-pycommon python3Packages.pyyaml ];
  passthru.rosExecDepends = [ ament-index-python composition-interfaces launch lifecycle-msgs rclpy ];

  meta = {
    description = "ROS specific extensions to the launch tool.";
    license = with lib.licenses; [ asl20 ];
  };
}
