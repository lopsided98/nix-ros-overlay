
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, wuji-sdk-vendor }:
buildRosPackage {
  pname = "ros-lyrical-wuji-tools";
  version = "2026.12.7-r1";

  src = fetchurl {
    url = "https://github.com/wuji-technology/wuji-ros2-release/archive/release/lyrical/wuji_tools/2026.12.7-1.tar.gz";
    name = "2026.12.7-1.tar.gz";
    sha256 = "c859583d9d44bc4d48a7135dc8adae5d2c51fcae13b3e42dd1bc918b7168edc1";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ wuji-sdk-vendor ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ wuji-sdk-vendor ];

  meta = {
    description = "Command-line tools for Wuji devices.";
    license = with lib.licenses; [ mit ];
  };
}
