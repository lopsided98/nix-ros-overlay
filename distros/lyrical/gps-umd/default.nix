
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, gps-msgs, gps-tools, gpsd-client }:
buildRosPackage {
  pname = "ros-lyrical-gps-umd";
  version = "4.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/gps_umd-release/archive/release/lyrical/gps_umd/4.1.0-1.tar.gz";
    name = "4.1.0-1.tar.gz";
    sha256 = "545132098a547cfc5b33fb5721b54d92563995860d6fc19a603807e1c2f3eef7";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ gps-msgs gps-tools gpsd-client ];

  meta = {
    description = "gps_umd metapackage";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
