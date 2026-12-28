
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, behaviortree-cpp, nlohmann_json, pugixml, rclcpp, std-msgs }:
buildRosPackage {
  pname = "ros-humble-btick";
  version = "1.0.1-r1";

  src = fetchurl {
    url = "https://github.com/SherifFathey/btick-release/archive/release/humble/btick/1.0.1-1.tar.gz";
    name = "1.0.1-1.tar.gz";
    sha256 = "c8b26a3569d64dfb4416e1017fffb30440fb0c202244c970c6d68fb8a5cba522";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ behaviortree-cpp nlohmann_json pugixml rclcpp std-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ behaviortree-cpp rclcpp std-msgs ];

  meta = {
    description = "BTick - Lightweight client library for ROS 2 BehaviorTree observation and Nav2 logging";
    license = with lib.licenses; [ asl20 ];
  };
}
