
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-bayes, mrpt-common, mrpt-comms, mrpt-containers, mrpt-core, mrpt-data, mrpt-graphs, mrpt-graphslam, mrpt-gui, mrpt-hwdrivers, mrpt-imgui, mrpt-imgui-vendor, mrpt-io, mrpt-libapps-cli, mrpt-libapps-gui, mrpt-maps, mrpt-math, mrpt-nav, mrpt-obs, mrpt-opengl, mrpt-poses, mrpt-random, mrpt-rtti, mrpt-serialization, mrpt-slam, mrpt-system, mrpt-topography, mrpt-typemeta }:
buildRosPackage {
  pname = "ros-rolling-mrpt-examples-cpp";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/rolling/mrpt_examples_cpp/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "5ccf02ebf55d6a0f10e9b3639fa52c6f62d3146bdd7451391cc1913a80d8892f";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  propagatedBuildInputs = [ mrpt-bayes mrpt-common mrpt-comms mrpt-containers mrpt-core mrpt-data mrpt-graphs mrpt-graphslam mrpt-gui mrpt-hwdrivers mrpt-imgui mrpt-imgui-vendor mrpt-io mrpt-libapps-cli mrpt-libapps-gui mrpt-maps mrpt-math mrpt-nav mrpt-obs mrpt-opengl mrpt-poses mrpt-random mrpt-rtti mrpt-serialization mrpt-slam mrpt-system mrpt-topography mrpt-typemeta ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "C++ examples demonstrating MRPT functionality";
    license = with lib.licenses; [ bsd3 ];
  };
}
