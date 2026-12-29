
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, tobas-cpp-code-style-example }:
buildRosPackage {
  pname = "ros-jazzy-tobas-code-style";
  version = "2.16.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_code_style/2.16.11-1.tar.gz";
    name = "2.16.11-1.tar.gz";
    sha256 = "f49c2dfcfba92dc94a7844554a6db388ad71ffbe49c353fbca11f209cc2e285c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ tobas-cpp-code-style-example ];

  meta = {
    description = "Reference package demonstrating the Tobas C++ and CMake coding style.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
