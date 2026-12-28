
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, image-transport, pluginlib, rclcpp, ros-environment, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs, zdepth }:
buildRosPackage {
  pname = "ros-lyrical-zdepth-image-transport";
  version = "3.0.2-r4";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_3rdparty-release/archive/release/lyrical/zdepth_image_transport/3.0.2-4.tar.gz";
    name = "3.0.2-4.tar.gz";
    sha256 = "660b5551eed4e0f1d178f9457345a93db64dc0367cd9e2c8fb783e6aff1872b2";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  propagatedBuildInputs = [ image-transport pluginlib rclcpp sensor-msgs std-msgs zdepth ];
  nativeBuildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ image-transport pluginlib rclcpp rosidl-default-runtime sensor-msgs std-msgs zdepth ];

  meta = {
    description = "The zdepth_image_transport package";
    license = with lib.licenses; [ bsd3 ];
  };
}
