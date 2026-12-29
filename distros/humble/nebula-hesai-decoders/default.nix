
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-gtest, ament-lint-auto, autoware-cmake, boost, nebula-core-common, nebula-core-decoders, nebula-hesai-common, ros-environment }:
buildRosPackage {
  pname = "ros-humble-nebula-hesai-decoders";
  version = "1.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/nebula-release/archive/release/humble/nebula_hesai_decoders/1.6.0-1.tar.gz";
    name = "1.6.0-1.tar.gz";
    sha256 = "774c782f93b9d14a7afde15eea8e2f9a75fc8ede8a1528b160a4f90102a804c2";
  };

  buildType = "ament_cmake";
  buildInputs = [ autoware-cmake ros-environment ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ];
  propagatedBuildInputs = [ boost nebula-core-common nebula-core-decoders nebula-hesai-common ];
  nativeBuildInputs = [ autoware-cmake ros-environment ];
  passthru.rosExecDepends = [ nebula-core-common nebula-core-decoders nebula-hesai-common ];

  meta = {
    description = "Nebula Hesai Decoders Library";
    license = with lib.licenses; [ asl20 ];
  };
}
