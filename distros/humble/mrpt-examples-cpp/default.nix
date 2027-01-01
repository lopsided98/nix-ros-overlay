
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, mrpt-bayes, mrpt-common, mrpt-comms, mrpt-containers, mrpt-core, mrpt-data, mrpt-graphs, mrpt-graphslam, mrpt-gui, mrpt-hwdrivers, mrpt-imgui, mrpt-imgui-vendor, mrpt-io, mrpt-libapps-cli, mrpt-libapps-gui, mrpt-maps, mrpt-math, mrpt-nav, mrpt-obs, mrpt-opengl, mrpt-poses, mrpt-random, mrpt-rtti, mrpt-serialization, mrpt-slam, mrpt-system, mrpt-topography, mrpt-typemeta }:
buildRosPackage {
  pname = "ros-humble-mrpt-examples-cpp";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/humble/mrpt_examples_cpp/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "cad44e914dfec67269f93a84d5e1d94d392b9f6e8826c06bcc093c06cc479c2c";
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
