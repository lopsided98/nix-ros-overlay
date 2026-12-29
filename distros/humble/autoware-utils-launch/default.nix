
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-pep257, launch, launch-ros, python3Packages }:
buildRosPackage {
  pname = "ros-humble-autoware-utils-launch";
  version = "1.12.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_utils-release/archive/release/humble/autoware_utils_launch/1.12.0-1.tar.gz";
    name = "1.12.0-1.tar.gz";
    sha256 = "383bdf1ccdd4cc5c4d49690bc7d9f2d41e9319359a4f558d8da0432afe7500c5";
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
