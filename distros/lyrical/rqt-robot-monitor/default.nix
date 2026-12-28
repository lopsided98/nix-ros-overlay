
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-flake8, ament-pep257, diagnostic-msgs, python-qt-binding, python3Packages, qt-gui, qt-gui-py-common, rclpy, rosidl-default-generators, rqt-gui, rqt-gui-py, rqt-py-common }:
buildRosPackage {
  pname = "ros-lyrical-rqt-robot-monitor";
  version = "1.0.7-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rqt_robot_monitor-release/archive/release/lyrical/rqt_robot_monitor/1.0.7-1.tar.gz";
    name = "1.0.7-1.tar.gz";
    sha256 = "f4afc085f7de82badddb90ade52bee627e727a6b204bef582abc06ae0e780970";
  };

  buildType = "ament_python";
  buildInputs = [ rosidl-default-generators ];
  checkInputs = [ ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.rospkg ];
  nativeBuildInputs = [ rosidl-default-generators ];
  passthru.rosExecDepends = [ diagnostic-msgs python-qt-binding qt-gui qt-gui-py-common rclpy rqt-gui rqt-gui-py rqt-py-common ];

  meta = {
    description = "rqt_robot_monitor displays diagnostics_agg topics messages that
   are published by <a href=\"http://www.ros.org/wiki/diagnostic_aggregator\">diagnostic_aggregator</a>.
   rqt_robot_monitor is a direct port to rqt of
   <a href=\"http://www.ros.org/wiki/robot_monitor\">robot_monitor</a>. All
   diagnostics are fall into one of three tree panes depending on the status of
   diagnostics (normal, warning, error/stale). Status are shown in trees to
   represent their hierarchy. Worse status dominates the higher level status.<br/>
   <ul>
    Ex. 'Computer' category has 3 sub devices. 2 are green but 1 is error. Then
        'Computer' becomes error.
   </ul>
  You can look at the detail of each status by double-clicking the tree nodes.<br/>

  Currently re-usable API to other pkgs are not explicitly provided.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
