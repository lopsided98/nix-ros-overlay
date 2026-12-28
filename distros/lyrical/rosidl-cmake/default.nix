
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, ament-lint-auto, ament-lint-common, python3Packages, rosidl-pycommon }:
buildRosPackage {
  pname = "ros-lyrical-rosidl-cmake";
  version = "5.2.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl-release/archive/release/lyrical/rosidl_cmake/5.2.4-1.tar.gz";
    name = "5.2.4-1.tar.gz";
    sha256 = "8c201b80ff98fd832a5fcdf9ba86feeb5b290126d34fa03051a6c29d5017bae0";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-python ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ ament-cmake python3Packages.empy ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python python3Packages.empy ];
  passthru.rosExecDepends = [ rosidl-pycommon ];

  meta = {
    description = "The CMake functionality to invoke code generation for ROS interface files.";
    license = with lib.licenses; [ asl20 ];
  };
}
