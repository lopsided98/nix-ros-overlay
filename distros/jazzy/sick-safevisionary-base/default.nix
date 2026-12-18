
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake }:
buildRosPackage {
  pname = "ros-jazzy-sick-safevisionary-base";
  version = "1.0.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/sick_safevisionary_base-release/archive/release/jazzy/sick_safevisionary_base/1.0.2-1.tar.gz";
    name = "1.0.2-1.tar.gz";
    sha256 = "9fc312033da9c86f036f0221d9bbe977b6c03bec5efb35462ab0332dde7828d5";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The package provides the basic hardware interface to the SICK safeVisionary sensor";
    license = with lib.licenses; [ asl20 zlib "Unlicense" ];
  };
}
