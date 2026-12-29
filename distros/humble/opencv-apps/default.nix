
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-index-python, class-loader, compressed-image-transport, curl, cv-bridge, geometry-msgs, image-proc, image-publisher, image-transport, image-view, launch-ros, launch-testing-ament-cmake, message-filters, nav-msgs, python3Packages, rclcpp, rclcpp-components, ros-environment, rosidl-default-generators, rosidl-default-runtime, rosidl-runtime-py, sensor-msgs, std-msgs, std-srvs, tf2-msgs, tf2-ros, topic-tools, vision-msgs, visualization-msgs }:
buildRosPackage {
  pname = "ros-humble-opencv-apps";
  version = "3.1.2-r1";

  src = fetchurl {
    url = "https://github.com/ros-perception/opencv_apps-release/archive/release/humble/opencv_apps/3.1.2-1.tar.gz";
    name = "3.1.2-1.tar.gz";
    sha256 = "f4c029e58655cab38e707f91a7cfa5c3b454bcd577547f53afa2d6fa0b3768e9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  checkInputs = [ ament-index-python compressed-image-transport image-proc image-publisher launch-ros launch-testing-ament-cmake python3Packages.numpy python3Packages.opencv4 rosidl-runtime-py tf2-msgs topic-tools ];
  propagatedBuildInputs = [ class-loader curl cv-bridge geometry-msgs image-transport message-filters nav-msgs rclcpp rclcpp-components sensor-msgs std-msgs std-srvs tf2-ros vision-msgs visualization-msgs ];
  nativeBuildInputs = [ ament-cmake ros-environment rosidl-default-generators ];
  passthru.rosExecDepends = [ class-loader cv-bridge geometry-msgs image-transport image-view message-filters nav-msgs rclcpp rclcpp-components rosidl-default-runtime sensor-msgs std-msgs std-srvs tf2-ros vision-msgs visualization-msgs ];

  meta = {
    description = "<p>opencv_apps provides various nodes that run internally OpenCV's functionalities and publish the result as ROS topics. With opencv_apps, you can skip writing OpenCV application codes for a lot of its functionalities by simply running a launch file that corresponds to OpenCV's functionality you want.</p>
    <ul>
      <li>You can have a look at all launch files provided here (be sure to choose the correct branch. As of Sept. 2016 indigo branch is used for ROS Indigo, Jade, and Kinetic distros).</li>
      <li>The nodes are documented in <a href=\"https://ros-perception.github.io/opencv_apps/\">the documentation</a> (and <a href=\"http://wiki.ros.org/opencv_apps\">the wiki</a> for ROS 1).</li>
    </ul>
    <p>The most of code is originally taken from https://github.com/Itseez/opencv/tree/master/samples/cpp</p>";
    license = with lib.licenses; [ bsd3 ];
  };
}
