
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, geometry-msgs, python3Packages, rclpy, rosbag2, rqt-bag, rqt-gui, rqt-gui-py, rqt-plot, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-humble-rqt-bag-plugins";
  version = "1.1.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rqt_bag-release/archive/release/humble/rqt_bag_plugins/1.1.6-1.tar.gz";
    name = "1.1.6-1.tar.gz";
    sha256 = "7414d1f230d68a6de242e8e004a020521dbeae055c28ab90e1abb11896312d39";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.pillow python3Packages.pycairo ];
  passthru.rosExecDepends = [ geometry-msgs rclpy rosbag2 rqt-bag rqt-gui rqt-gui-py rqt-plot sensor-msgs std-msgs ];

  meta = {
    description = "rqt_bag provides a GUI plugin for displaying and replaying ROS bag files.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
