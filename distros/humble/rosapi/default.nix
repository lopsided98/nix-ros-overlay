
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-mypy, ament-cmake-pytest, ament-cmake-python, builtin-interfaces, example-interfaces, geometry-msgs, rcl-interfaces, rclpy, rmw-dds-common, ros2interface, ros2node, ros2param, ros2service, ros2topic, rosapi-msgs, rosbridge-library, rosidl-adapter, rosidl-runtime-py, sensor-msgs, shape-msgs }:
buildRosPackage {
  pname = "ros-humble-rosapi";
  version = "2.0.9-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosbridge_suite-release/archive/release/humble/rosapi/2.0.9-1.tar.gz";
    name = "2.0.9-1.tar.gz";
    sha256 = "75973c4c28a506f917193b9c4688a32dde20402785209ed56f35a35be7812c97";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-mypy ament-cmake-pytest example-interfaces geometry-msgs rmw-dds-common sensor-msgs shape-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ builtin-interfaces rcl-interfaces rclpy ros2interface ros2node ros2param ros2service ros2topic rosapi-msgs rosbridge-library rosidl-adapter rosidl-runtime-py ];

  meta = {
    description = "Provides services for getting various ROS meta-information, including ROS topic, services, interfaces or
action servers and managing ROS parameters.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
