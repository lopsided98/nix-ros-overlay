
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, rosbag2-cpp, std-srvs, tobas-command-msgs-adapter, tobas-debug-msgs-adapter, tobas-drone-msgs-adapter, tobas-linux, tobas-msgs-adapter, tobas-node, tobas-path-tools }:
buildRosPackage {
  pname = "ros-jazzy-tobas-rosbag-recorder";
  version = "2.16.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_rosbag_recorder/2.16.11-1.tar.gz";
    name = "2.16.11-1.tar.gz";
    sha256 = "02cb4143e073aa1105af66898504eba483cfb6556764e32d9327738f0a212663";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ rosbag2-cpp std-srvs tobas-command-msgs-adapter tobas-debug-msgs-adapter tobas-drone-msgs-adapter tobas-linux tobas-msgs-adapter tobas-node tobas-path-tools ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rosbag2-cpp std-srvs tobas-command-msgs-adapter tobas-debug-msgs-adapter tobas-drone-msgs-adapter tobas-linux tobas-msgs-adapter tobas-node tobas-path-tools ];

  meta = {
    description = "Configurable recorder for Tobas command, sensor, model, debug, and state topics.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
