
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-index-python, ament-lint-auto, ament-lint-common, python-qt-binding, qt-gui, rclpy, rosidl-adapter, rosidl-default-generators, rosidl-default-runtime, rosidl-parser }:
buildRosPackage {
  pname = "ros-rolling-rqt-py-common";
  version = "2.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rqt-release/archive/release/rolling/rqt_py_common/2.1.0-1.tar.gz";
    name = "2.1.0-1.tar.gz";
    sha256 = "2e57b4950de01efd25c731157653826d18792ddd02848ea1c9160df24f3e2fcd";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common rosidl-adapter rosidl-default-generators rosidl-default-runtime ];
  propagatedBuildInputs = [ rclpy ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ ament-index-python python-qt-binding qt-gui rclpy rosidl-parser ];

  meta = {
    description = "rqt_py_common provides common functionality for rqt plugins written in Python.

    Functionality included in this package should cover generic ROS concepts and
    should not introduce any special dependencies beside \"ros_base\".";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
