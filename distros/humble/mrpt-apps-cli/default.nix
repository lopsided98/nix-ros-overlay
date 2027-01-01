
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-config, mrpt-hwdrivers, mrpt-io, mrpt-libapps-cli, mrpt-maps, mrpt-obs, mrpt-slam, mrpt-system }:
buildRosPackage {
  pname = "ros-humble-mrpt-apps-cli";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/humble/mrpt_apps_cli/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "bf8492d69877a2cceab3f5dd8cc4cbb7d08cb3a5e9d5d459c3d0ad68c5f4087c";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  propagatedBuildInputs = [ mrpt-common mrpt-config mrpt-hwdrivers mrpt-io mrpt-libapps-cli mrpt-maps mrpt-obs mrpt-slam mrpt-system ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "MRPT command line applications";
    license = with lib.licenses; [ bsd3 ];
  };
}
