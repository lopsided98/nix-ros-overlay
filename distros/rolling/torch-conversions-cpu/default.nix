
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-cppcheck, ament-cmake-gtest, ament-cmake-ros, ament-lint-auto, ament-lint-common, launch-ros, launch-testing, launch-testing-ament-cmake, libtorch-vendor, pluginlib, python3Packages, rmw-fastrtps-cpp, torch-conversions }:
buildRosPackage {
  pname = "ros-rolling-torch-conversions-cpu";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/torch_conversions_cpu/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "3f0ad570cc5c054cc9b8520315458b3f93f37fa1ec591e5dcf195d7f869feb2b";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-cppcheck ament-cmake-gtest ament-cmake-ros ament-lint-auto ament-lint-common launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rmw-fastrtps-cpp ];
  propagatedBuildInputs = [ libtorch-vendor pluginlib torch-conversions ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ libtorch-vendor pluginlib torch-conversions ];

  meta = {
    description = "CPU plugin for the Torch conversion registry.";
    license = with lib.licenses; [ asl20 ];
  };
}
