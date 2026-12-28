
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ackermann-msgs, ament-cmake, ament-cmake-black, ament-cmake-copyright, ament-cmake-flake8, ament-cmake-lint-cmake, ament-cmake-mypy, ament-cmake-python, ament-cmake-xmllint, ament-lint-auto, generate-parameter-library, joy-linux, raph-interfaces, rclpy, sensor-msgs, std-srvs }:
buildRosPackage {
  pname = "ros-jazzy-raph-teleop";
  version = "1.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_common-release/archive/release/jazzy/raph_teleop/1.2.0-1.tar.gz";
    name = "1.2.0-1.tar.gz";
    sha256 = "f3f596f3ec61beaffcc64034422fbb8498473c9b229ad6e223c3c82de34badf9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-black ament-cmake-copyright ament-cmake-flake8 ament-cmake-lint-cmake ament-cmake-mypy ament-cmake-xmllint ament-lint-auto ];
  propagatedBuildInputs = [ generate-parameter-library ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ ackermann-msgs generate-parameter-library joy-linux raph-interfaces rclpy sensor-msgs std-srvs ];

  meta = {
    description = "Scripts and launch files for Raph Rover teleoperation";
    license = with lib.licenses; [ mit ];
  };
}
