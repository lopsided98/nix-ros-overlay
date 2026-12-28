
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-python, automatika-ros-sugar, builtin-interfaces, geometry-msgs, python3Packages, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-automatika-embodied-agents";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/automatika_embodied_agents-release/archive/release/lyrical/automatika_embodied_agents/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "21353b1a836e280c057c4f499a38db584651146ad8992d0ed4339697524fb3ea";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python rosidl-default-generators ];
  checkInputs = [ python3Packages.pytest ];
  propagatedBuildInputs = [ automatika-ros-sugar builtin-interfaces geometry-msgs python3Packages.httpx python3Packages.platformdirs python3Packages.tqdm python3Packages.websockets sensor-msgs std-msgs ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python rosidl-default-generators ];
  passthru.rosExecDepends = [ automatika-ros-sugar builtin-interfaces geometry-msgs rosidl-default-runtime sensor-msgs std-msgs ];

  meta = {
    description = "agents";
    license = with lib.licenses; [ mit ];
  };
}
