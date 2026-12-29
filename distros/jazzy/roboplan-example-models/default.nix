
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, python3, python3Packages, roboplan-common }:
buildRosPackage {
  pname = "ros-jazzy-roboplan-example-models";
  version = "0.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/roboplan-release/archive/release/jazzy/roboplan_example_models/0.9.0-1.tar.gz";
    name = "0.9.0-1.tar.gz";
    sha256 = "a22724b7c5b80425053f13bbe6b8062f06f7961f9d80e22574a06025ee4642b3";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python python3 python3Packages.nanobind python3Packages.typing-extensions ];
  propagatedBuildInputs = [ roboplan-common ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];
  passthru.rosExecDepends = [ roboplan-common ];

  meta = {
    description = "Robot descriptions for RoboPlan testing and examples.";
    license = with lib.licenses; [ mit ];
  };
}
