
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-auto, ament-lint-auto, autoware-cmake, autoware-euclidean-cluster-object-detector, autoware-ground-filter, autoware-lint-common, autoware-perception-objects-converter }:
buildRosPackage {
  pname = "ros-jazzy-autoware-core-perception";
  version = "1.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/autoware_core-release/archive/release/jazzy/autoware_core_perception/1.9.0-1.tar.gz";
    name = "1.9.0-1.tar.gz";
    sha256 = "6e5b64cf2489ccf65f5e06530b74b314d851c1cffcdc2ba98859c9961d917a92";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-auto autoware-cmake ];
  checkInputs = [ ament-lint-auto autoware-lint-common ];
  nativeBuildInputs = [ ament-cmake-auto autoware-cmake ];
  passthru.rosExecDepends = [ autoware-euclidean-cluster-object-detector autoware-ground-filter autoware-perception-objects-converter ];

  meta = {
    description = "The autoware_core_perception package";
    license = with lib.licenses; [ asl20 ];
  };
}
