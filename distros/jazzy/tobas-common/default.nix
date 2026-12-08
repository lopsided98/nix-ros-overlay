
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, tobas-algorithm, tobas-control, tobas-dsp, tobas-eigen-conversions, tobas-eigen-msgs, tobas-eigen-msgs-adapter, tobas-eigen-tools, tobas-geographic, tobas-ic-drivers, tobas-ic-drivers-ros, tobas-kdl, tobas-kdl-conversions, tobas-kdl-msgs, tobas-kdl-msgs-adapter, tobas-linux, tobas-math, tobas-nlp, tobas-path-tools, tobas-quadprog, tobas-ros2-tools, tobas-std-msgs, tobas-std-msgs-adapter, tobas-std-tools, tobas-string-tools, tobas-time-tools, tobas-trajectory-generation, tobas-urdf, tobas-xml-tools, tobas-yaml-tools }:
buildRosPackage {
  pname = "ros-jazzy-tobas-common";
  version = "2.16.10-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_common/2.16.10-2.tar.gz";
    name = "2.16.10-2.tar.gz";
    sha256 = "2220c70a2398bc207fd1c55b54fd8007be18bda429395c9acd6f05f7f2c66a59";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ tobas-algorithm tobas-control tobas-dsp tobas-eigen-conversions tobas-eigen-msgs tobas-eigen-msgs-adapter tobas-eigen-tools tobas-geographic tobas-ic-drivers tobas-ic-drivers-ros tobas-kdl tobas-kdl-conversions tobas-kdl-msgs tobas-kdl-msgs-adapter tobas-linux tobas-math tobas-nlp tobas-path-tools tobas-quadprog tobas-ros2-tools tobas-std-msgs tobas-std-msgs-adapter tobas-std-tools tobas-string-tools tobas-time-tools tobas-trajectory-generation tobas-urdf tobas-xml-tools tobas-yaml-tools ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Aggregation package for reusable Tobas C++ and ROS 2 utility libraries.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
