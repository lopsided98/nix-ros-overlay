
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-flake8, ament-pep257, plansys2-msgs, python3Packages, rclpy, ros2cli }:
buildRosPackage {
  pname = "ros-lyrical-plansys2-tui-cli";
  version = "4.0.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_planning_system-release/archive/release/lyrical/plansys2_tui_cli/4.0.0-1.tar.gz";
    name = "4.0.0-1.tar.gz";
    sha256 = "86df6e5483b0f78f21965f687a4bc93ee6ca818b3bd26703399ba4cd0e694fd3";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-flake8 ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ plansys2-msgs python3Packages.platformdirs python3Packages.pygments python3Packages.rich python3Packages.typing-extensions rclpy ];
  passthru.rosExecDepends = [ plansys2-msgs rclpy ros2cli ];

  meta = {
    description = "PlanSys2 TUI (Textual) and ros2cli tools.";
    license = with lib.licenses; [ asl20 mit ];
  };
}
