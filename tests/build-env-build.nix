# Build-time tests of buildEnv from distros/build-env, for behavior
# that evaluation (./build-env.nix) cannot show. The environment has
# no packages, so that building it is cheap.
{ pkgs, lib }:
let
  env = pkgs.rosPackages.rolling.buildEnv {
    postBuild = ''
      echo run >> "$out/post-build-runs"
    '';
  };
in
{
  testPostBuildRunsOnce = pkgs.runCommand "build-env-post-build-runs-once" { } ''
    runs=$(wc -l < ${env}/post-build-runs)
    if [ "$runs" -ne 1 ]; then
      echo "buildEnv ran postBuild $runs times, expected 1"
      exit 1
    fi
    touch $out
  '';
}
