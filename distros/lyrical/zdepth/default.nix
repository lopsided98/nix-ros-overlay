
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, ros-environment }:
buildRosPackage {
  pname = "ros-lyrical-zdepth";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/zdepth/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "0a818c45fa513aadd4ca610e1753e0450554949b7e0e89151f93026fa41775ed";
  };

  buildType = "cmake";
  buildInputs = [ cmake ros-environment ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The zdepth package";
    license = with lib.licenses; [ bsd3 ];
  };
}
