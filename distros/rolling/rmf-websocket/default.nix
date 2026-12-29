
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-catch2, ament-cmake-uncrustify, backward-ros, boost, eigen, nlohmann-json-schema-validator-vendor, nlohmann_json, rclcpp, rmf-utils }:
buildRosPackage {
  pname = "ros-rolling-rmf-websocket";
  version = "2.15.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rmf_ros2-release/archive/release/rolling/rmf_websocket/2.15.1-1.tar.gz";
    name = "2.15.1-1.tar.gz";
    sha256 = "faf706cd0b12ba3cfe4331c1ad821afc3dcc7d4f2c20730179c667bed882fde2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake eigen ];
  checkInputs = [ ament-cmake-catch2 ament-cmake-uncrustify ];
  propagatedBuildInputs = [ backward-ros boost nlohmann-json-schema-validator-vendor nlohmann_json rclcpp rmf-utils ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ backward-ros nlohmann-json-schema-validator-vendor rclcpp rmf-utils ];

  meta = {
    description = "A package managing the websocket api endpoints in RMF system.";
    license = with lib.licenses; [ asl20 ];
  };
}
