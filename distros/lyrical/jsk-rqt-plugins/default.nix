
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, ament-cmake-python, ament-index-python, builtin-interfaces, cv-bridge, diagnostic-msgs, image-view2, jsk-gui-msgs, jsk-recognition-msgs, jsk-ros1-ros2-compat, launch, launch-ros, launch-testing, launch-testing-ament-cmake, python-qt-binding, python3Packages, qt-gui-py-common, resource-retriever, ros-environment, rosidl-runtime-py, rqt-gui, rqt-gui-py, rqt-plot, rqt-py-common, std-msgs, std-srvs, visualization-msgs, xorg }:
buildRosPackage {
  pname = "ros-lyrical-jsk-rqt-plugins";
  version = "3.0.2-r1";

  src = fetchurl {
    url = "https://github.com/tork-a/jsk_visualization-release/archive/release/lyrical/jsk_rqt_plugins/3.0.2-1.tar.gz";
    name = "3.0.2-1.tar.gz";
    sha256 = "a7e8e449ab26d90f6baeef32fd03f3105799ddf6634366fa7172515acad69228";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  checkInputs = [ ament-cmake-pytest diagnostic-msgs launch-ros launch-testing launch-testing-ament-cmake python3Packages.pytest rosidl-runtime-py visualization-msgs xorg.xorgserver ];
  propagatedBuildInputs = [ jsk-recognition-msgs python3Packages.matplotlib python3Packages.numpy python3Packages.opencv4 python3Packages.pyyaml python3Packages.scikit-learn ];
  nativeBuildInputs = [ ament-cmake ament-cmake-python jsk-ros1-ros2-compat ros-environment ];
  passthru.rosExecDepends = [ ament-index-python builtin-interfaces cv-bridge image-view2 jsk-gui-msgs jsk-recognition-msgs jsk-ros1-ros2-compat launch launch-ros python-qt-binding qt-gui-py-common resource-retriever rosidl-runtime-py rqt-gui rqt-gui-py rqt-plot rqt-py-common std-msgs std-srvs ];

  meta = {
    description = "The jsk_rqt_plugins package";
    license = with lib.licenses; [ bsd3 ];
  };
}
