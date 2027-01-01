
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, glfw3, mrpt-common, mrpt-graphs, mrpt-graphslam, mrpt-gui, mrpt-hwdrivers, mrpt-img, mrpt-imgui, mrpt-imgui-vendor, mrpt-kinematics, mrpt-libapps-cli, mrpt-libapps-gui, mrpt-maps, mrpt-nav, mrpt-obs, mrpt-opengl, mrpt-slam, mrpt-tfest, mrpt-topography }:
buildRosPackage {
  pname = "ros-jazzy-mrpt-apps-gui";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/jazzy/mrpt_apps_gui/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "55d7493b13c5847a0ea88d4ed3b2971d34a8102e585fd94afe11df6ea5675f38";
  };

  buildType = "cmake";
  buildInputs = [ cmake eigen ];
  propagatedBuildInputs = [ glfw3 mrpt-common mrpt-graphs mrpt-graphslam mrpt-gui mrpt-hwdrivers mrpt-img mrpt-imgui mrpt-imgui-vendor mrpt-kinematics mrpt-libapps-cli mrpt-libapps-gui mrpt-maps mrpt-nav mrpt-obs mrpt-opengl mrpt-slam mrpt-tfest mrpt-topography ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "MRPT graphical user interface applications";
    license = with lib.licenses; [ bsd3 ];
  };
}
