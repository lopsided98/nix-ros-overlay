
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, builtin-interfaces, geometry-msgs, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-lyrical-mapoi-interfaces";
  version = "0.6.1-r1";

  src = fetchurl {
    url = "https://github.com/shimz-robotics/mapoi-release/archive/release/lyrical/mapoi_interfaces/0.6.1-1.tar.gz";
    name = "0.6.1-1.tar.gz";
    sha256 = "c9052c50bb076c996529a18c6b48eec8ece963d46188f4cc02903012f700f201";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rosidl-default-generators ];
  propagatedBuildInputs = [ builtin-interfaces geometry-msgs rosidl-default-runtime ];
  nativeBuildInputs = [ ament-cmake ];

  meta = {
    description = "msg and srv files used by mapoi packages";
    license = with lib.licenses; [ mit ];
  };
}
