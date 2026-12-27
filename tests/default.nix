# Tests of this repo's Nix functions. The tests only evaluate expressions;
# the result is a derivation that fails to build when any test fails, so that
# Hydra and `nix flake check` report it. Run with
#
#   nix-build tests
#
# On failure, the build log lists the failed tests with their actual and
# expected values.
#
# Each test file is a function taking { pkgs, lib } and returning tests in
# the format of lib.runTests, i.e.
# { testName = { expr = ...; expected = ...; }; ... }. List new test files
# in testFiles below.
{ pkgs ? import ../. { } }:
let
  inherit (pkgs) lib;

  testFiles = [
    ./build-env.nix
    ./distros.nix
  ];

  # Failed tests of one file, each named <file>.<test>.
  failuresIn = file:
    map (f: f // { name = "${lib.removeSuffix ".nix" (baseNameOf file)}.${f.name}"; })
      (lib.runTests (import file { inherit pkgs lib; }));

  failures = lib.concatMap failuresIn testFiles;
in
pkgs.runCommand "nix-ros-overlay-tests" {
  # Without the context, a derivation in a test result would become a
  # dependency of this one and be built.
  report = builtins.unsafeDiscardStringContext (lib.generators.toPretty { } failures);
} (if failures == [ ] then ''
  touch $out
'' else ''
  echo "Failed tests:"
  echo "$report"
  exit 1
'')
