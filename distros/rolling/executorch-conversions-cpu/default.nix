
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-cppcheck, ament-cmake-gtest, ament-cmake-ros, ament-lint-auto, ament-lint-common, executorch-conversions, executorch-vendor, launch-ros, launch-testing, launch-testing-ament-cmake, pluginlib, python3Packages, rmw-fastrtps-cpp }:
buildRosPackage {
  pname = "ros-rolling-executorch-conversions-cpu";
  version = "0.1.3-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_buffer_backends-release/archive/release/rolling/executorch_conversions_cpu/0.1.3-2.tar.gz";
    name = "0.1.3-2.tar.gz";
    sha256 = "cfb042bef05743bcf60a461aebcd142a98319fdd0fc652c8ff6092fbffdabef8";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-cmake-cppcheck ament-cmake-gtest ament-cmake-ros ament-lint-auto ament-lint-common executorch-vendor launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rmw-fastrtps-cpp ];
  propagatedBuildInputs = [ executorch-conversions pluginlib ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ executorch-conversions pluginlib ];

  meta = {
    description = "CPU plugin for the ExecuTorch conversion registry.";
    license = with lib.licenses; [ asl20 ];
  };
}
