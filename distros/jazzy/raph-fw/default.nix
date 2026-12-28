
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-copyright, ament-cmake-lint-cmake, ament-cmake-mypy, ament-index-python, ament-lint-auto, python3Packages, raph-interfaces, rcl-interfaces, rclpy, sensor-msgs, std-msgs, std-srvs }:
buildRosPackage {
  pname = "ros-jazzy-raph-fw";
  version = "1.2.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/raph_robot-release/archive/release/jazzy/raph_fw/1.2.2-1.tar.gz";
    name = "1.2.2-1.tar.gz";
    sha256 = "258a26005fbe7158bddb96f43f716dc2f1b6f5269bb2ee45f282a8139853d4f2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-copyright ament-cmake-lint-cmake ament-cmake-mypy ament-lint-auto python3Packages.types-pyyaml ];
  propagatedBuildInputs = [ python3Packages.pyyaml python3Packages.rich python3Packages.zeroconf raph-interfaces ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-index-python raph-interfaces rcl-interfaces rclpy sensor-msgs std-msgs std-srvs ];

  meta = {
    description = "Binary releases of the RaphCore firmware and related utilities";
    license = with lib.licenses; [ mit ];
  };
}
