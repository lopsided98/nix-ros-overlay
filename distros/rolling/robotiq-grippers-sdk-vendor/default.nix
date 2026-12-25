
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-vendor-package }:
buildRosPackage {
  pname = "ros-rolling-robotiq-grippers-sdk-vendor";
  version = "1.4.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/robotiq-ros-release/archive/release/rolling/robotiq_grippers_sdk_vendor/1.4.1-1.tar.gz";
    name = "1.4.1-1.tar.gz";
    sha256 = "fc920672601a596011bf1f081158fecd4f8e8c4eb91d5e2bfcba74ce679cab88";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-vendor-package ];
  nativeBuildInputs = [ ament-cmake ament-cmake-vendor-package ];

  meta = {
    description = "Builds the Robotiq grippers C++ SDK (github.com/robotiq/robotiq-sdk, grippers/) at a pinned version, for the ROS packages that use it.";
    license = with lib.licenses; [ bsd3 mit ];
  };
}
