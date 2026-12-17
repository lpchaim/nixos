{
  inputs,
  lib,
  ...
}: let
  inherit (inputs.self.lib) mkPkgs;
in (final: prev: {
  channels =
    lib.mapAttrs
    (channel: input:
      mkPkgs {
        inherit (prev.stdenv.hostPlatform) system;
        nixpkgs = input;
      })
    {
      default = inputs.nixpkgs;
      stable = inputs.nixpkgs-stable;
      unstable = inputs.nixpkgs-unstable;
      unstable-small = inputs.nixpkgs-unstable-small;
    };
})
