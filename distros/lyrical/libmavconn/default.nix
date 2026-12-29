
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-google-benchmark, ament-cmake-gtest, ament-cmake-pytest, ament-lint-auto, ament-lint-common, asio, console-bridge, mavlink, openssl, python3Packages }:
buildRosPackage {
  pname = "ros-lyrical-libmavconn";
  version = "2.18.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mavros-release/archive/release/lyrical/libmavconn/2.18.0-1.tar.gz";
    name = "2.18.0-1.tar.gz";
    sha256 = "7713c90c1599a96758fa20f9f723a872c407cbd9ea1f768c7486b97576524498";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake python3Packages.empy ];
  checkInputs = [ ament-cmake-google-benchmark ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common python3Packages.websockets ];
  propagatedBuildInputs = [ asio console-bridge mavlink openssl ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ mavlink ];

  meta = {
    description = "MAVLink communication library.
    This library provide unified connection handling classes
    and URL to connection object mapper.

    This library can be used in standalone programs.";
    license = with lib.licenses; [ gpl3Only lgpl3Only bsdOriginal ];
  };
}
