# Depends on hello-ros both at build time and at run time, so the tests can
# check that both resolve, including when cross-compiling.
{ buildRosPackage, hello-ros }:
buildRosPackage {
  pname = "world-ros";
  version = "1.0.0";
  src = ./.;
  buildType = "ament_cmake";
  nativeBuildInputs = [ hello-ros ];
  propagatedBuildInputs = [ hello-ros ];
}
