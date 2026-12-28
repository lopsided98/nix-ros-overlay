
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-pep257, launch, launch-ros, python3Packages }:
buildRosPackage {
  pname = "ros-jazzy-autoware-utils-launch";
  version = "1.12.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_utils-release/archive/release/jazzy/autoware_utils_launch/1.12.0-1.tar.gz";
    name = "1.12.0-1.tar.gz";
    sha256 = "16a674f10e0bb0286ca9d6bb9ed78c394bb1574de68347633fb24ebf5f3cbe10";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-pep257 python3Packages.pytest ];
  propagatedBuildInputs = [ python3Packages.pyyaml ];
  passthru.rosExecDepends = [ launch launch-ros ];

  meta = {
    description = "The autoware_utils_launch package";
    license = with lib.licenses; [ asl20 ];
  };
}
