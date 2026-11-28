# A package set in superflore's layout: a generated.nix overlay that calls
# the package expressions.
self: super: {
  world-ros = self.callPackage ./world-ros { };
}
