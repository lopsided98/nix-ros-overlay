
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, cmake, coal, git, jrl-cmakemodules, pinocchio, python3, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-example-robot-descriptions";
  version = "7.0.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/example-robot-descriptions-release/archive/release/lyrical/example_robot_descriptions/7.0.0-1.tar.gz";
    name = "7.0.0-1.tar.gz";
    sha256 = "2c9c5dbd3652b8592a2219c3454163b99c998bb378ee536f27111d548bbe79db";
  };

  buildType = "cmake";
  buildInputs = [ cmake git jrl-cmakemodules ];
  propagatedBuildInputs = [ coal pinocchio python3 python3Packages.numpy ];
  nativeBuildInputs = [ cmake ];
  passthru.rosExecDepends = [ ament-cmake coal pinocchio ];

  meta = {
    description = "Set of robot URDFs for benchmarking and developed examples.";
    license = with lib.licenses; [ bsd2 asl20 bsd2 bsd3 bsdOriginal "ISC" mpl20 ];
  };
}
