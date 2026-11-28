# A package without dependencies, as ros2nix writes them: one
# <pkg>/default.nix per package.
{ buildRosPackage }:
buildRosPackage {
  pname = "hello-ros";
  version = "1.0.0";
  src = ./.;
  buildType = "ament_cmake";
}
