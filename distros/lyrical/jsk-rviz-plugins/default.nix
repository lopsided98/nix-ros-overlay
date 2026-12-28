
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-index-cpp, ament-index-python, boost, cv-bridge, diagnostic-msgs, eigen, geometry-msgs, image-publisher, image-transport, jsk-footstep-msgs, jsk-gui-msgs, jsk-hark-msgs, jsk-recognition-msgs, jsk-recognition-utils, jsk-ros1-ros2-compat, launch, launch-ros, launch-testing, launch-testing-ament-cmake, libGL, libGLU, opencv, pluginlib, python3Packages, qt5, rclcpp, resource-retriever, ros-environment, rosidl-default-generators, rosidl-default-runtime, rviz-common, rviz-default-plugins, rviz-ogre-vendor, rviz-rendering, rviz2, sensor-msgs, std-msgs, std-srvs, visualization-msgs, xorg }:
buildRosPackage {
  pname = "ros-lyrical-jsk-rviz-plugins";
  version = "3.0.2-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_visualization-release/archive/release/lyrical/jsk_rviz_plugins/3.0.2-1.tar.gz";
    name = "3.0.2-1.tar.gz";
    sha256 = "90b2b64f42f4c7fce6cd2006a77095097b9cbfeab62bd1cbf06317a7ee4e1b44";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake boost eigen ros-environment rosidl-default-generators ];
  checkInputs = [ launch-testing launch-testing-ament-cmake libGL libGLU python3Packages.pytest xorg.xorgserver ];
  propagatedBuildInputs = [ action-msgs ament-index-cpp cv-bridge diagnostic-msgs geometry-msgs image-transport jsk-footstep-msgs jsk-gui-msgs jsk-hark-msgs jsk-recognition-msgs jsk-recognition-utils jsk-ros1-ros2-compat opencv opencv.cxxdev pluginlib python3Packages.numpy python3Packages.scipy qt5.qtbase rclcpp resource-retriever rviz-common rviz-default-plugins rviz-ogre-vendor rviz-rendering sensor-msgs std-msgs std-srvs visualization-msgs ];
  nativeBuildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ action-msgs ament-index-cpp ament-index-python cv-bridge diagnostic-msgs geometry-msgs image-publisher image-transport jsk-footstep-msgs jsk-gui-msgs jsk-hark-msgs jsk-recognition-msgs jsk-recognition-utils jsk-ros1-ros2-compat launch launch-ros pluginlib rclcpp resource-retriever rosidl-default-runtime rviz-common rviz-default-plugins rviz-ogre-vendor rviz-rendering rviz2 sensor-msgs std-msgs std-srvs visualization-msgs ];

  meta = {
    description = "The jsk_rviz_plugins package";
    license = with lib.licenses; [ bsd3 "OFL-1.1" "CC-BY-SA-3.0" "CC-BY-4.0" ];
  };
}
