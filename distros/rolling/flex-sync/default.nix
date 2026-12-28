
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-clang-format, ament-cmake, ament-cmake-clang-format, ament-cmake-gtest, ament-lint-auto, ament-lint-common, geometry-msgs, rclcpp, rclcpp-components, rosidl-default-runtime, std-msgs }:
buildRosPackage {
  pname = "ros-rolling-flex-sync";
  version = "2.0.1-r2";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/flex_sync-release/archive/release/rolling/flex_sync/2.0.1-2.tar.gz";
    name = "2.0.1-2.tar.gz";
    sha256 = "5e966f3cfb803bacc4532024560001dad36121b66761f8d4ce7071510e69d5fb";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-clang-format ament-cmake-clang-format ament-cmake-gtest ament-lint-auto ament-lint-common geometry-msgs std-msgs ];
  propagatedBuildInputs = [ ament-cmake-clang-format rclcpp rclcpp-components ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ ament-cmake-clang-format rclcpp rclcpp-components rosidl-default-runtime ];

  meta = {
    description = "ros2 package for syncing variable number of topics";
    license = with lib.licenses; [ asl20 ];
  };
}
