
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-index-python, python3Packages, rclpy, yasmin, yasmin-factory }:
buildRosPackage {
  pname = "ros-jazzy-yasmin-plugins-manager";
  version = "6.1.5-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/yasmin-release/archive/release/jazzy/yasmin_plugins_manager/6.1.5-1.tar.gz";
    name = "6.1.5-1.tar.gz";
    sha256 = "0b7bde79e42c71752dc0da5dfcac94e3b1501c89f9715758bbfffc293c3c6f9c";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.lxml yasmin yasmin-factory ];
  passthru.rosExecDepends = [ ament-index-python rclpy yasmin yasmin-factory ];

  meta = {
    description = "Plugin discovery and caching for YASMIN states.";
    license = with lib.licenses; [ asl20 ];
  };
}
