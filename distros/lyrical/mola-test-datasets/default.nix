
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-lint-cmake, ament-cmake-uncrustify, ament-cmake-xmllint, ament-lint-auto, cmake, ros-environment }:
buildRosPackage {
  pname = "ros-lyrical-mola-test-datasets";
  version = "0.7.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola_test_datasets-release/archive/release/lyrical/mola_test_datasets/0.7.0-1.tar.gz";
    name = "0.7.0-1.tar.gz";
    sha256 = "faa81f2e549bc6f376dad9e8799a696aa62dec1491ba5cc222470b44f58d82aa";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gtest cmake ros-environment ];
  checkInputs = [ ament-cmake-lint-cmake ament-cmake-uncrustify ament-cmake-xmllint ament-lint-auto ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gtest cmake ];

  meta = {
    description = "Small SLAM dataset extracts used for demos or unit tests in the rest of MOLA packages";
    license = with lib.licenses; [ bsd3 bsd3 cc-by-nc-sa-30 cc-by-30 cc-by-30 cc-by-nc-sa-40 cc-by-sa-40 cc-by-30 cc-by-nc-sa-30 ];
  };
}
