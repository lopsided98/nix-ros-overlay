
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, catch2, cereal, cmake, doxygen, eigen, git, graphviz, jrl-cmakemodules, matio, ros-environment, simde }:
buildRosPackage {
  pname = "ros-humble-proxsuite";
  version = "0.8.4-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/proxsuite-release/archive/release/humble/proxsuite/0.8.4-2.tar.gz";
    name = "0.8.4-2.tar.gz";
    sha256 = "5ae16fac767760200e900ed143fefdd91173b68763b609df1f89ce737a2e15a7";
  };

  buildType = "cmake";
  buildInputs = [ cmake doxygen git graphviz jrl-cmakemodules ros-environment ];
  checkInputs = [ catch2 matio ];
  propagatedBuildInputs = [ cereal eigen simde ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "The Advanced Proximal Optimization Toolbox";
    license = with lib.licenses; [ bsd2 ];
  };
}
