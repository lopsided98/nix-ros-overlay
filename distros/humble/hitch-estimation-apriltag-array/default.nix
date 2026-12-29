
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, apriltag-ros, geometry-msgs, rclpy, sensor-msgs, tf-transformations, tf2-ros }:
buildRosPackage {
  pname = "ros-humble-hitch-estimation-apriltag-array";
  version = "0.0.2-r3";

  src = fetchurl {
    url = "https://github.com/li9i/hitch-estimation-apriltag-array-release/archive/release/humble/hitch_estimation_apriltag_array/0.0.2-3.tar.gz";
    name = "0.0.2-3.tar.gz";
    sha256 = "c90c20d9e5f0c6ab1cddc59849494ab2058f3fec4de442acfffc55ff689891ad";
  };

  buildType = "ament_python";
  buildInputs = [ ament-cmake ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ apriltag-ros geometry-msgs rclpy sensor-msgs tf-transformations tf2-ros ];

  meta = {
    description = "A package that estimates the hitch joint state between a robot and a
    trailer by optical recognition of an array of April tags mounted at the
    front of the trailer by the rear camera of the robot";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
