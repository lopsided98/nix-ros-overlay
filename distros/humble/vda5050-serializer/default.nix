
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, python3Packages }:
buildRosPackage {
  pname = "ros-humble-vda5050-serializer";
  version = "2.0.2-r1";

  src = fetchurl {
    url = "https://github.com/inorbit-ai/ros_amr_interop-release/archive/release/humble/vda5050_serializer/2.0.2-1.tar.gz";
    name = "2.0.2-1.tar.gz";
    sha256 = "0ba858ac04aa75a574351a85a61fa1c6bc275a8c120134bdf93a5e72cf6e1018";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];

  meta = {
    description = "The serialization/deserialization functions to be loaded into the mqtt_bridge. During (de-)serialization
    the case of the keys is corrected from snake_case on ROS side to dromedaryCase on MQTT/JSON side";
    license = with lib.licenses; [ asl20 ];
  };
}
