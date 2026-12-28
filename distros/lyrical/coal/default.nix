
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, assimp, boost, cmake, doxygen, eigen, eigenpy, git, octomap, python3, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-coal";
  version = "3.0.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/coal-release/archive/release/lyrical/coal/3.0.3-2.tar.gz";
    name = "3.0.3-2.tar.gz";
    sha256 = "ad2bde9cf60721b25b867f56ae148eb0e205b4b7e71a440c11006ad685e525a6";
  };

  buildType = "cmake";
  buildInputs = [ cmake doxygen git python3Packages.lxml ];
  propagatedBuildInputs = [ assimp boost eigen eigenpy octomap python3 python3Packages.numpy ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ eigenpy ];

  meta = {
    description = "An extension of the Flexible Collision Library.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
