
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, cppzmq, git, rclcpp, ros-environment, sqlite, tinyxml-2 }:
buildRosPackage {
  pname = "ros-lyrical-behaviortree-cpp";
  version = "4.11.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/behaviortree_cpp_v4-release/archive/release/lyrical/behaviortree_cpp/4.11.2-1.tar.gz";
    name = "4.11.2-1.tar.gz";
    sha256 = "7251507e76976a785a2669d429745adfa41f69f995751fdde8e68d6c39731357";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake git ros-environment ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ ament-index-cpp cppzmq rclcpp sqlite tinyxml-2 ];
  nativeBuildInputs = [ ament-cmake git ];
  passthru.rosExecDepends = [ ament-index-cpp rclcpp ];

  meta = {
    description = "This package provides the Behavior Trees core library.";
    license = with lib.licenses; [ mit ];
  };
}
