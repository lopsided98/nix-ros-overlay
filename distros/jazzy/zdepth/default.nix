
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, ros-environment }:
buildRosPackage {
  pname = "ros-jazzy-zdepth";
  version = "3.0.2-r2";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/jazzy/zdepth/3.0.2-2.tar.gz";
    name = "3.0.2-2.tar.gz";
    sha256 = "92b864cd68590d665dc0e90189baaef872ce3398ec3d7e738114c7565e02e7b9";
  };

  buildType = "cmake";
  buildInputs = [ cmake ros-environment ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The zdepth package";
    license = with lib.licenses; [ bsd3 ];
  };
}
