
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, builtin-interfaces, geometry-msgs, jsk-footstep-msgs, pcl-msgs, ros-environment, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-jsk-recognition-msgs";
  version = "2.0.1-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_recognition-release/archive/release/lyrical/jsk_recognition_msgs/2.0.1-1.tar.gz";
    name = "2.0.1-1.tar.gz";
    sha256 = "fbaefa989044e7f25eb48facc59281362685611dde4324518b00eb2d538ed7ba";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs jsk-footstep-msgs pcl-msgs sensor-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  passthru.rosExecDepends = [ builtin-interfaces geometry-msgs jsk-footstep-msgs pcl-msgs rosidl-default-runtime sensor-msgs std-msgs ];

  meta = {
    description = "ROS messages for jsk_pcl_ros and jsk_perception.";
    license = with lib.licenses; [ bsd3 ];
  };
}
