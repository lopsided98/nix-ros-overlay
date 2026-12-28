
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, ament-xmllint, geometry-msgs, launch, launch-ros, launch-yaml, mocap4r2-interfaces, python3Packages, rclpy, std-srvs, tf2-ros-py }:
buildRosPackage {
  pname = "ros-jazzy-mocap4r2-gt-tools";
  version = "2.0.0-r1";

  src = fetchurl {
    url = "https://github.com/MOCAP4ROS2-Project/mocap4r2-release/archive/release/jazzy/mocap4r2_gt_tools/2.0.0-1.tar.gz";
    name = "2.0.0-1.tar.gz";
    sha256 = "1d074c0c9ef6f69facd59c7caf2c9756b76522f559d29929e7168e3ccd663812";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.numpy python3Packages.pyyaml ];
  passthru.rosExecDepends = [ geometry-msgs launch launch-ros launch-yaml mocap4r2-interfaces rclpy std-srvs tf2-ros-py ];

  meta = {
    description = "Ground-truth tools of MOCAP4ROS2: online localization error (ATE/RPE) with TUM export, map-mocap frame alignment and marker body calibration";
    license = with lib.licenses; [ asl20 ];
  };
}
