
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-clang-format, ament-cmake-cppcheck, ament-cmake-cpplint, ament-cmake-lint-cmake, ament-cmake-ros, ament-cmake-xmllint, ament-lint-auto, can-msgs, diagnostic-msgs, diagnostic-updater, fmt, linuxHeaders, rclcpp, rclcpp-components }:
buildRosPackage {
  pname = "ros-lyrical-nobleo-socketcan-bridge";
  version = "1.1.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/nobleo_socketcan_bridge-release/archive/release/lyrical/nobleo_socketcan_bridge/1.1.0-1.tar.gz";
    name = "1.1.0-1.tar.gz";
    sha256 = "d83321479ca949848e44d916d496a2f99e179c4ec26c48b5391262914c399b48";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-ros fmt ];
  checkInputs = [ ament-cmake-clang-format ament-cmake-cppcheck ament-cmake-cpplint ament-cmake-lint-cmake ament-cmake-xmllint ament-lint-auto ];
  propagatedBuildInputs = [ can-msgs diagnostic-msgs diagnostic-updater linuxHeaders rclcpp rclcpp-components ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ can-msgs diagnostic-msgs diagnostic-updater rclcpp rclcpp-components ];

  meta = {
    description = "Simple wrapper around SocketCAN";
    license = with lib.licenses; [ asl20 ];
  };
}
