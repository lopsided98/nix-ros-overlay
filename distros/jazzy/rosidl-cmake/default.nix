
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, ament-lint-auto, ament-lint-common, python3Packages, rosidl-pycommon }:
buildRosPackage {
  pname = "ros-jazzy-rosidl-cmake";
  version = "4.6.11-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidl-release/archive/release/jazzy/rosidl_cmake/4.6.11-1.tar.gz";
    name = "4.6.11-1.tar.gz";
    sha256 = "e737d7e7c1c6eed8e44bcfab224e2becc91edaeaf07bfc2736bfc54b460e90aa";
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
