
# Copyright 2027 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, cmake, eigen, glfw3, mrpt-common, mrpt-graphs, mrpt-graphslam, mrpt-gui, mrpt-hwdrivers, mrpt-img, mrpt-imgui, mrpt-imgui-vendor, mrpt-kinematics, mrpt-libapps-cli, mrpt-libapps-gui, mrpt-maps, mrpt-nav, mrpt-obs, mrpt-opengl, mrpt-slam, mrpt-tfest, mrpt-topography }:
buildRosPackage {
  pname = "ros-lyrical-mrpt-apps-gui";
  version = "3.9.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt3-release/archive/release/lyrical/mrpt_apps_gui/3.9.0-1.tar.gz";
    name = "3.9.0-1.tar.gz";
    sha256 = "b01c06c73094edb0322583ddc8e62b9370737a7c6c2dae0feeb9af517069a359";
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
