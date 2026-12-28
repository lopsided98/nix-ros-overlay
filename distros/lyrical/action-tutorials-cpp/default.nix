
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, example-interfaces, rclcpp, rclcpp-action, rclcpp-components }:
buildRosPackage {
  pname = "ros-lyrical-action-tutorials-cpp";
  version = "0.37.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/demos-release/archive/release/lyrical/action_tutorials_cpp/0.37.11-1.tar.gz";
    name = "0.37.11-1.tar.gz";
    sha256 = "72ab594619c3676377bd3b94d0d703a6483e1ebff8ab1d54de965db4b82fef91";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ example-interfaces rclcpp rclcpp-action rclcpp-components ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ example-interfaces rclcpp rclcpp-action rclcpp-components ];

  meta = {
    description = "C++ action tutorial cpp code";
    license = with lib.licenses; [ asl20 ];
  };
}
