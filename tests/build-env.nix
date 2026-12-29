# Tests of buildEnv from distros/build-env.
{ pkgs, lib }:
let
  # Create a custom distro, reusing the fixture packages from the
  # ./distros.nix tests. Their dependencies are under our control, so
  # package updates in rolling will not break the tests here.
  rosPackages = pkgs.rosPackages.lib.mkRosDistro {
    distro = "build-env-test";
    base = pkgs.rosPackages.rolling;
    packages = [
      ./fixtures/pkg-dir # hello-ros
      ./fixtures/generated-dir # world-ros, propagates hello-ros
    ];
  };
  inherit (rosPackages) buildEnv hello-ros world-ros;

  # A ROS package propagating both a ROS and a non-ROS package.
  mixed-ros = world-ros.overrideAttrs (old: {
    pname = "mixed-ros";
    propagatedBuildInputs = old.propagatedBuildInputs ++ [ pkgs.zlib ];
  });

  # ROS packages with <exec_depend>s that are not propagated.
  withExecDepends = pname: rosExecDepends: hello-ros.overrideAttrs (old: {
    inherit pname;
    passthru = old.passthru // { inherit rosExecDepends; };
  });
  exec-ros = withExecDepends "exec-ros" [ world-ros ];
  cycle-a-ros = withExecDepends "cycle-a-ros" [ cycle-b-ros ];
  cycle-b-ros = withExecDepends "cycle-b-ros" [ cycle-a-ros ];

  names = map (p: p.pname or p.name);
  sortedNames = ps: lib.naturalSort (names ps);

  env = buildEnv { paths = [ world-ros ]; };

  # How the environment's programs are wrapped: "prefix", "suffix" or null.
  wrapping = drv:
    if lib.hasInfix "--prefix AMENT_PREFIX_PATH " drv.postBuild then "prefix"
    else if lib.hasInfix "--suffix AMENT_PREFIX_PATH " drv.postBuild then "suffix"
    else null;
  hasMakeWrapper = drv: lib.elem pkgs.makeWrapper drv.nativeBuildInputs;
  evaluates = drv: (builtins.tryEval drv.drvPath).success;
in
{
  # Selection of packages

  testPathsIncludePropagatedRosPackages = {
    expr = sortedNames env.paths;
    expected = [ "hello-ros" "world-ros" ];
  };
  testPathsIncludeRosExecDepends = {
    expr = sortedNames (buildEnv { paths = [ exec-ros ]; }).paths;
    expected = [ "exec-ros" "hello-ros" "world-ros" ];
  };
  testPathsWithCyclicRosExecDepends = {
    expr = sortedNames (buildEnv { paths = [ cycle-a-ros ]; }).paths;
    expected = [ "cycle-a-ros" "cycle-b-ros" ];
  };
  testPathsHaveNoDuplicates = {
    expr = sortedNames (buildEnv { paths = [ world-ros hello-ros world-ros ]; }).paths;
    expected = [ "hello-ros" "world-ros" ];
  };
  testPathsIgnoreNull = {
    expr = names (buildEnv { paths = [ null hello-ros ]; }).paths;
    expected = [ "hello-ros" ];
  };
  testPathsIncludePythonModules = {
    expr = lib.elem rosPackages.python3Packages.pyyaml
      (buildEnv { paths = [ rosPackages.python3Packages.pyyaml ]; }).paths;
    expected = true;
  };
  testNonRosPackagesArePropagated = {
    expr = let e = buildEnv { paths = [ hello-ros pkgs.zlib ]; }; in {
      paths = names e.paths;
      propagated = lib.elem "zlib" (names e.propagatedBuildInputs);
    };
    expected = { paths = [ "hello-ros" ]; propagated = true; };
  };
  testNonRosDependenciesArePropagated = {
    expr = let e = buildEnv { paths = [ mixed-ros ]; }; in {
      paths = sortedNames e.paths;
      propagated = lib.elem "zlib" (names e.propagatedBuildInputs);
    };
    expected = { paths = [ "hello-ros" "mixed-ros" ]; propagated = true; };
  };
  testWithoutPathsEvaluates = {
    expr = evaluates (buildEnv { });
    expected = true;
  };

  # Wrapping of programs

  testWrapsWithPrefixByDefault = {
    expr = { wrapping = wrapping env; makeWrapper = hasMakeWrapper env; };
    expected = { wrapping = "prefix"; makeWrapper = true; };
  };
  testUnderlayWrapsWithSuffix = {
    expr = wrapping (buildEnv { paths = [ hello-ros ]; underlay = true; });
    expected = "suffix";
  };
  testWrapProgramsFalse = {
    expr = let e = buildEnv { paths = [ hello-ros ]; wrapPrograms = false; }; in
      { wrapping = wrapping e; makeWrapper = hasMakeWrapper e; };
    expected = { wrapping = null; makeWrapper = false; };
  };
  testUnderlayWithoutWrapProgramsFails = {
    expr = evaluates (buildEnv {
      paths = [ hello-ros ];
      underlay = true;
      wrapPrograms = false;
    });
    expected = false;
  };

  # Other arguments and attributes

  testPostBuildIsExtended = {
    expr = let
      e = buildEnv { paths = [ hello-ros ]; postBuild = "echo custom\n"; };
    in {
      custom = lib.hasPrefix "echo custom\n" e.postBuild;
      setupHook = lib.hasInfix "setup-hook-builder.pl" e.postBuild;
    };
    expected = { custom = true; setupHook = true; };
  };
  testNixpkgsBuildEnvArgumentsArePassed = {
    expr = (buildEnv { paths = [ hello-ros ]; pathsToLink = [ "/share" ]; }).pathsToLink;
    expected = [ "/share" ];
  };
  testPassthruIsKept = {
    expr = let e = buildEnv { paths = [ hello-ros ]; passthru.custom = 1; }; in
      { inherit (e) custom; hasEnv = e ? env; };
    expected = { custom = 1; hasEnv = true; };
  };
  testInteractiveEnvContainsEnvironment = {
    expr = map (p: p.drvPath) env.env.buildInputs == [ env.drvPath ];
    expected = true;
  };
  # fixupPhase is needed for setup hooks and input propagation.
  testRunsFixupPhase = {
    expr = { inherit (env) buildCommand phases; };
    expected = { buildCommand = null; phases = [ "buildPhase" "fixupPhase" ]; };
  };

  # overrideAttrs

  testOverrideAttrsKeepsEnvironment = {
    expr = let e = env.overrideAttrs { custom = "1"; }; in
      { inherit (e) custom phases; paths = sortedNames e.paths; };
    expected = {
      custom = "1";
      phases = [ "buildPhase" "fixupPhase" ];
      paths = [ "hello-ros" "world-ros" ];
    };
  };
  testOverrideAttrsUnderlay = {
    expr = wrapping (env.overrideAttrs { underlay = true; });
    expected = "suffix";
  };
  testOverrideAttrsWrapPrograms = {
    expr = let e = env.overrideAttrs { wrapPrograms = false; }; in
      { wrapping = wrapping e; makeWrapper = hasMakeWrapper e; };
    expected = { wrapping = null; makeWrapper = false; };
  };
}
