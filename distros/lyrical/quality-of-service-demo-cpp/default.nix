
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, example-interfaces, launch, launch-ros, launch-testing, rclcpp, rclcpp-components, rcutils, rmw, rmw-implementation-cmake, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-quality-of-service-demo-cpp";
  version = "0.37.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/demos-release/archive/release/lyrical/quality_of_service_demo_cpp/0.37.11-1.tar.gz";
    name = "0.37.11-1.tar.gz";
    sha256 = "6e31f5e4d07d2a449220b3bb00ad3aa023375838f80ec60bd1e4c712fc53680c";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rmw-implementation-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common launch launch-testing ];
  propagatedBuildInputs = [ example-interfaces rclcpp rclcpp-components rcutils rmw sensor-msgs ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ example-interfaces launch-ros rclcpp rclcpp-components rcutils rmw sensor-msgs ];

  meta = {
    description = "C++ Demo applications for Quality of Service features";
    license = with lib.licenses; [ asl20 ];
  };
}
