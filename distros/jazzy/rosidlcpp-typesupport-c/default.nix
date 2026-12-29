
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-core, ament-cmake-ros, ament-index-python, fmt, nlohmann_json, rcpputils, rcutils, ros-environment, rosidl-cli, rosidl-generator-c, rosidl-pycommon, rosidl-runtime-c, rosidl-typesupport-interface, rosidl-typesupport-introspection-c, rosidlcpp-generator-core, rosidlcpp-parser }:
buildRosPackage {
  pname = "ros-jazzy-rosidlcpp-typesupport-c";
  version = "0.5.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidlcpp-release/archive/release/jazzy/rosidlcpp_typesupport_c/0.5.0-1.tar.gz";
    name = "0.5.0-1.tar.gz";
    sha256 = "99ebf3bb0fd14a8d2314a8ad8b10fe0fd50003703b3330bf78f7f4a4ef7055bf";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros ros-environment rosidl-typesupport-introspection-c ];
  propagatedBuildInputs = [ ament-cmake-core fmt nlohmann_json rcpputils rcutils rosidl-runtime-c rosidlcpp-generator-core rosidlcpp-parser ];
  nativeBuildInputs = [ ament-cmake-core ament-cmake-ros ];
  passthru.rosExecDepends = [ ament-index-python rcpputils rcutils rosidl-cli rosidl-generator-c rosidl-pycommon rosidl-typesupport-interface rosidlcpp-generator-core rosidlcpp-parser ];

  meta = {
    description = "Generate the type support for C messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
