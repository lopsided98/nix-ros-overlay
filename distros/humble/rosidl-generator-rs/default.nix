
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, ros-environment, rosidl-cmake, rosidl-generator-c, rosidl-parser, rosidl-typesupport-c, rosidl-typesupport-interface }:
buildRosPackage {
  pname = "ros-humble-rosidl-generator-rs";
  version = "0.5.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl_rust-release/archive/release/humble/rosidl_generator_rs/0.5.0-1.tar.gz";
    name = "0.5.0-1.tar.gz";
    sha256 = "76d4505d723bba653fa11c7c54033505a45690f43fd962fbc0a11a15b7de3623";
  };

  buildType = "ament_cmake";
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common rosidl-cmake rosidl-generator-c ];
  propagatedBuildInputs = [ ament-cmake ros-environment rosidl-cmake rosidl-generator-c rosidl-typesupport-c rosidl-typesupport-interface ];
  nativeBuildInputs = [ ament-cmake ros-environment rosidl-cmake rosidl-typesupport-c rosidl-typesupport-interface ];
  passthru.rosExecDepends = [ rosidl-generator-c rosidl-parser ];

  meta = {
    description = "Generate the ROS interfaces in Rust.";
    license = with lib.licenses; [ asl20 ];
  };
}
