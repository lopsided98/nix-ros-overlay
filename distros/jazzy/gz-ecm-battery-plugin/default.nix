
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, gz-common-vendor, gz-msgs-vendor, gz-plugin-vendor, gz-sim-vendor, gz-transport-vendor }:
buildRosPackage {
  pname = "ros-jazzy-gz-ecm-battery-plugin";
  version = "1.4.0-r1";

  src = fetchurl {
    url = "https://github.com/rponguil/gz_ecm_battery_plugin-release/archive/release/jazzy/gz_ecm_battery_plugin/1.4.0-1.tar.gz";
    name = "1.4.0-1.tar.gz";
    sha256 = "11f89270931afa6ff028d698d2bb1a282bac2aad0744d9ac6c3d08997721ee7f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ];
  propagatedBuildInputs = [ gz-common-vendor gz-msgs-vendor gz-plugin-vendor gz-sim-vendor gz-transport-vendor ];
  nativeBuildInputs = [ ament-cmake ];
  passthru.rosExecDepends = [ gz-common-vendor gz-msgs-vendor gz-plugin-vendor gz-sim-vendor gz-transport-vendor ];

  meta = {
    description = "Gazebo Sim battery plugin implementing an Equivalent-Circuit Model (ESC,
    Plett 2015) with up to two RC polarization branches and hysteresis, for a
    cell or a series/parallel pack, with a CC-CV charger and a low-voltage
    cutoff -- a drop-in, chemistry-agnostic alternative to the stock
    LinearBatteryPlugin for any Gazebo model.";
    license = with lib.licenses; [ mit ];
  };
}
