
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, rcf-common, rcf-fake-driver, rcf-hardware-interface, rcf-joint-limits-interface, rcf-standard-driver-interface, rcf-standard-hardware, rcf-transmission-interface }:
buildRosPackage {
  pname = "ros-jazzy-rcf";
  version = "0.0.3-r1";

  src = fetchurl {
    url = "https://github.com/robot-control-frame/rcf_ros2-release/archive/release/jazzy/rcf/0.0.3-1.tar.gz";
    name = "0.0.3-1.tar.gz";
    sha256 = "43ea8ef3ac9cfe222901e332132a14ffb35514a17cd8c359dfed30639cdd8b79";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ rcf-common rcf-fake-driver rcf-hardware-interface rcf-joint-limits-interface rcf-standard-driver-interface rcf-standard-hardware rcf-transmission-interface ];

  meta = {
    description = "Metapackage for the complete RCF control framework: common utilities, hardware/joint-limit/transmission interfaces, the standard servo hardware interface and its fake driver plugin.";
    license = with lib.licenses; [ asl20 ];
  };
}
