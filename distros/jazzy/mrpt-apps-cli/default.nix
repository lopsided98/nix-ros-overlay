
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-config, mrpt-hwdrivers, mrpt-io, mrpt-libapps-cli, mrpt-maps, mrpt-obs, mrpt-slam, mrpt-system }:
buildRosPackage {
  pname = "ros-jazzy-mrpt-apps-cli";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/jazzy/mrpt_apps_cli/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "0b0fec822d40cd9152b9df9432a83399d917dd6ea7bebbc3f29a32e5e80eb045";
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
