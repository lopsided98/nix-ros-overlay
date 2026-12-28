
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, example-interfaces, rclcpp }:
buildRosPackage {
  pname = "ros-rolling-examples-rclcpp-deferred-service";
  version = "0.23.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/examples-release/archive/release/rolling/examples_rclcpp_deferred_service/0.23.0-1.tar.gz";
    name = "0.23.0-1.tar.gz";
    sha256 = "b190e80c8adeb46461b8afd32ab7fa611a9641f92682673c31d2e2fb7953c822";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ example-interfaces rclcpp ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ example-interfaces rclcpp ];

  meta = {
    description = "A service server example that defers sending its response";
    license = with lib.licenses; [ asl20 ];
  };
}
