
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-cppcheck, ament-cmake-gtest, ament-cmake-ros, ament-lint-auto, ament-lint-common, launch-ros, launch-testing, launch-testing-ament-cmake, libtorch-vendor, pluginlib, python3Packages, rmw-fastrtps-cpp, torch-conversions }:
buildRosPackage {
  pname = "ros-lyrical-torch-conversions-cpu";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/lyrical/torch_conversions_cpu/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "087eeefde6e131f8b94e1903d449450bbd401f6c2e92d9041746f86ae148adcc";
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
