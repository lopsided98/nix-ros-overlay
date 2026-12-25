
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake }:
buildRosPackage {
  pname = "ros-humble-sick-safevisionary-base";
  version = "1.0.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/sick_safevisionary_base-release/archive/release/humble/sick_safevisionary_base/1.0.2-1.tar.gz";
    name = "1.0.2-1.tar.gz";
    sha256 = "ba29e724ae14ddf458ef0fad7d27c80f8d733995762f4fb35056e012adbb47d7";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The package provides the basic hardware interface to the SICK safeVisionary sensor";
    license = with lib.licenses; [ asl20 zlib "Unlicense" ];
  };
}
