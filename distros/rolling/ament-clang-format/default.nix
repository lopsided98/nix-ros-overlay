
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-copyright, ament-cpplint, ament-flake8, ament-lint, ament-pep257, ament-xmllint, clang, python3Packages }:
buildRosPackage {
  pname = "ros-rolling-ament-clang-format";
  version = "0.22.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ament_lint-release/archive/release/rolling/ament_clang_format/0.22.1-1.tar.gz";
    name = "0.22.1-1.tar.gz";
    sha256 = "3f41231ed7eeccbc52c1e89c2dbf42878141ee364fc960490f1bc3eb2b9a7200";
  };

  buildType = "ament_python";
  checkInputs = [ ament-copyright ament-cpplint ament-flake8 ament-pep257 ament-xmllint python3Packages.pytest ];
  propagatedBuildInputs = [ clang python3Packages.pyyaml ];
  passthru.rosExecDepends = [ ament-lint ];

  meta = {
    description = "The ability to check code against style conventions using
    clang-format and generate xUnit test result files.";
    license = with lib.licenses; [ asl20 ];
  };
}
