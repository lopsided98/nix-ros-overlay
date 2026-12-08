
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, tobas-fixed-wing-controller, tobas-nonplanar-multi-controller, tobas-planar-multi-controller, tobas-random-axis-tilt-multi-controller, tobas-y-axis-tilt-multi-controller }:
buildRosPackage {
  pname = "ros-jazzy-tobas-controllers";
  version = "2.16.10-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/tobas-release/archive/release/jazzy/tobas_controllers/2.16.10-2.tar.gz";
    name = "2.16.10-2.tar.gz";
    sha256 = "9194c10457373ded1a45e481b5e5ecc1a94fd8944f6bf4c95bbf137bf0fe6585";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ tobas-fixed-wing-controller tobas-nonplanar-multi-controller tobas-planar-multi-controller tobas-random-axis-tilt-multi-controller tobas-y-axis-tilt-multi-controller ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "Aggregation package for Tobas fixed-wing and multicopter flight controllers.";
    license = with lib.licenses; [ gpl3Plus ];
  };
}
