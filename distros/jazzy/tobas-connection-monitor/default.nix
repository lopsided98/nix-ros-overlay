
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, tobas-constants, tobas-msgs, tobas-node }:
buildRosPackage {
  pname = "ros-jazzy-tobas-connection-monitor";
  version = "2.16.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_connection_monitor/2.16.11-1.tar.gz";
    name = "2.16.11-1.tar.gz";
    sha256 = "0e7a6bcd95bf907a7d1fd463b06dfc8914501a1ad1a9c08713b942111c988b0e";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ tobas-constants tobas-msgs tobas-node ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ tobas-constants tobas-msgs tobas-node ];

  meta = {
    description = "Heartbeat sender and receiver nodes for monitoring ROS 2 connection health.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
