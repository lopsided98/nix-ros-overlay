
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-index-cpp, cppzmq, git, rclcpp, ros-environment, sqlite, tinyxml-2 }:
buildRosPackage {
  pname = "ros-rolling-behaviortree-cpp";
  version = "4.11.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/behaviortree_cpp_v4-release/archive/release/rolling/behaviortree_cpp/4.11.2-1.tar.gz";
    name = "4.11.2-1.tar.gz";
    sha256 = "76275bc5b7d78fcf8ea5a10e824dc8909f0d35387340c40a783c278526b3adf2";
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
