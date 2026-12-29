
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-index-python, python3Packages, rclpy, yasmin, yasmin-factory }:
buildRosPackage {
  pname = "ros-lyrical-yasmin-plugins-manager";
  version = "6.1.5-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/yasmin-release/archive/release/lyrical/yasmin_plugins_manager/6.1.5-1.tar.gz";
    name = "6.1.5-1.tar.gz";
    sha256 = "b13f40eccb0e8f325985bd385e74a491cc5600f059f61d4fb2b4450e6687dd7d";
  };

  buildType = "ament_python";
  propagatedBuildInputs = [ python3Packages.lxml yasmin yasmin-factory ];
  passthru.rosExecDepends = [ ament-index-python rclpy yasmin yasmin-factory ];

  meta = {
    description = "Plugin discovery and caching for YASMIN states.";
    license = with lib.licenses; [ asl20 ];
  };
}
