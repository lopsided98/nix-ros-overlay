# Tests of rosPackages.lib.mkRosDistro and the flake's lib.rosDistroOverlay.
{ pkgs, lib }:
let
  inherit (pkgs.rosPackages.lib) mkRosDistro;
  inherit (import ../lib/distro-overlays.nix) rosDistroOverlay;

  pkgDir = ./fixtures/pkg-dir; # hello-ros, as <pkg>/default.nix
  generatedDir = ./fixtures/generated-dir; # world-ros, via generated.nix

  names = map (p: p.pname or p.name);
  rosDeps = p: lib.filter (d: d ? pname) p;

  standalone = mkRosDistro {
    distro = "standalone";
    packages = [ pkgDir generatedDir ];
  };

  layered = mkRosDistro {
    distro = "layered";
    base = pkgs.rosPackages.jazzy;
    packages = [
      pkgDir
      # Replaces a package of the base distro.
      (rosSelf: rosSuper: { rcutils = rosSelf.hello-ros; })
    ];
  };

  # A layered distro used as a base.
  layeredTwice = mkRosDistro {
    distro = "layered-twice";
    base = layered;
    packages = generatedDir;
  };

  withOverlay = args: pkgs.extend (rosDistroOverlay args);

  # rosDistroOverlay in a cross-compiling package set, where the distro's
  # packages are spliced.
  crossSystem = if pkgs.stdenv.hostPlatform.isAarch64 then "x86_64-linux" else "aarch64-linux";
  cross = import ../. {
    nixpkgs = pkgs.path;
    localSystem = pkgs.stdenv.buildPlatform.system;
    inherit crossSystem;
    overlays = [
      (rosDistroOverlay {
        distro = "cross-distro";
        base = "jazzy";
        packages = [ pkgDir generatedDir ];
      })
    ];
  };
  crossWorld = cross.rosPackages.cross-distro.world-ros;

in
{
  # mkRosDistro without base

  testStandaloneHasPackagesFromAllSources = {
    expr = standalone ? hello-ros && standalone ? world-ros;
    expected = true;
  };
  testStandaloneDependencyResolves = {
    expr = names (rosDeps standalone.world-ros.propagatedBuildInputs);
    expected = [ "hello-ros" ];
  };
  testStandaloneRosDistroIsName = {
    expr = standalone.hello-ros.rosDistro;
    expected = "standalone";
  };
  testStandaloneHasNoBundledPackages = {
    expr = standalone ? rclcpp;
    expected = false;
  };
  testStandaloneOverridesFromDefaultsToName = {
    expr = standalone.rosDistroArgs.overridesFrom;
    expected = "standalone";
  };
  testOverridesFromNull = {
    expr = (mkRosDistro {
      distro = "bare";
      packages = pkgDir;
      overridesFrom = null;
    }).hello-ros.name;
    expected = "hello-ros-1.0.0";
  };

  # mkRosDistro with base

  testLayeredKeepsBasePackages = {
    expr = layered ? rclcpp && layered ? hello-ros;
    expected = true;
  };
  testLayeredKeepsBaseRosDistro = {
    expr = layered.hello-ros.rosDistro;
    expected = "jazzy";
  };
  testLayeredKeepsBaseOverridesFrom = {
    expr = layered.rosDistroArgs.overridesFrom;
    expected = "jazzy";
  };
  testLayeredReplacesBasePackage = {
    expr = layered.rcutils.pname;
    expected = "hello-ros";
  };
  testLayeredReplacementReachesDependents = {
    expr = builtins.elem "hello-ros" (names (rosDeps layered.rcpputils.propagatedBuildInputs));
    expected = true;
  };
  testLayeredTwiceHasAllPackages = {
    expr = layeredTwice ? rclcpp && layeredTwice ? hello-ros && layeredTwice ? world-ros;
    expected = true;
  };
  testLayeredTwiceKeepsRosDistro = {
    expr = layeredTwice.world-ros.rosDistro;
    expected = "jazzy";
  };
  testLayeredTwiceAccumulatesPackages = {
    expr = lib.length layeredTwice.rosDistroArgs.packages;
    expected = lib.length pkgs.rosPackages.jazzy.rosDistroArgs.packages + 3;
  };

  # rosDistroOverlay

  testOverlayAddsDistro = {
    expr = (withOverlay {
      distro = "my-jazzy";
      base = "jazzy";
      packages = pkgDir;
    }).rosPackages.my-jazzy.hello-ros.rosDistro;
    expected = "jazzy";
  };
  testOverlayKeepsOtherDistros = {
    expr = (withOverlay {
      distro = "my-jazzy";
      base = "jazzy";
      packages = pkgDir;
    }).rosPackages ? jazzy;
    expected = true;
  };
  testOverlayAcceptsBaseScope = {
    expr = (withOverlay {
      distro = "my-jazzy";
      base = pkgs.rosPackages.jazzy;
      packages = pkgDir;
    }).rosPackages.my-jazzy ? rclcpp;
    expected = true;
  };
  testOverlayLayersOntoSameName = {
    expr = let jazzy = (withOverlay {
      distro = "jazzy";
      base = "jazzy";
      packages = pkgDir;
    }).rosPackages.jazzy; in jazzy ? rclcpp && jazzy ? hello-ros;
    expected = true;
  };
  testOverlayCrossSplicesBuildDependency = {
    expr = map (p: p.stdenv.hostPlatform.system) (rosDeps crossWorld.nativeBuildInputs);
    expected = [ pkgs.stdenv.buildPlatform.system ];
  };
  testOverlayCrossKeepsHostDependency = {
    expr = map (p: p.stdenv.hostPlatform.system) (rosDeps crossWorld.propagatedBuildInputs);
    expected = [ crossSystem ];
  };
}
