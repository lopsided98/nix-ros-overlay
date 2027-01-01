
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-lint-auto, ament-lint-common, mapoi-interfaces, mapoi-server, python3Packages, rclpy, std-msgs, std-srvs, tf2-ros }:
buildRosPackage {
  pname = "ros-lyrical-mapoi-webui";
  version = "0.6.1-r1";

  src = fetchurl {
    url = "https://github.com/shimz-robotics/mapoi-release/archive/release/lyrical/mapoi_webui/0.6.1-1.tar.gz";
    name = "0.6.1-1.tar.gz";
    sha256 = "8a59507e158dfbb59240a75564bfb9e2720c72a84d62e816dfa7f66111fd895a";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python ];
  checkInputs = [ ament-cmake-pytest ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ mapoi-interfaces mapoi-server python3Packages.flask python3Packages.pillow python3Packages.pyyaml rclpy std-msgs std-srvs tf2-ros ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python ];

  meta = {
    description = "Web UI for mapoi - POI editing, navigation, and robot monitoring";
    license = with lib.licenses; [ mit ];
  };
}
