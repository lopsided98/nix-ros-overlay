
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-gtest, ament-cmake-pytest, ament-index-python, ament-lint-auto, ament-lint-common, launch, nlohmann_json, python3Packages, rclcpp, ros2-medkit-cmake, ros2-medkit-gateway, std-msgs }:
buildRosPackage {
  pname = "ros-humble-ros2-medkit-lerobot";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_medkit-release/archive/release/humble/ros2_medkit_lerobot/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "d86f50a2dc7ebfcd48f7e5f916202a6a045fb010857a2cdddae2d37a3ceba63b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros2-medkit-cmake ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ nlohmann_json python3Packages.pyyaml rclcpp ros2-medkit-gateway std-msgs ];
  nativeBuildInputs = [ ament-cmake ros2-medkit-cmake ];
  passthru.rosExecDepends = [ ament-index-python launch rclcpp ros2-medkit-gateway std-msgs ];

  meta = {
    description = "Gateway plugin that puts each LeRobot watched by lerobot-medkit in the entity tree, as an external component with its policy and monitor apps.";
    license = with lib.licenses; [ asl20 ];
  };
}
