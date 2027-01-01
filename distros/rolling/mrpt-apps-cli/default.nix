
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-common, mrpt-config, mrpt-hwdrivers, mrpt-io, mrpt-libapps-cli, mrpt-maps, mrpt-obs, mrpt-slam, mrpt-system }:
buildRosPackage {
  pname = "ros-rolling-mrpt-apps-cli";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/rolling/mrpt_apps_cli/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "db9fae297f999d4a751fa5fff0ae61d5635667b253e4809d0455ec8240fd3ccd";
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
