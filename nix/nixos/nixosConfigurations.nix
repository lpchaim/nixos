{
  inputs,
  self,
  ...
}: let
  inherit (inputs.nixpkgs) lib;
  specialArgs = {inherit inputs self;};
  homeRoot = ../home;
  osRoot = ./.;
  mkNixos = host: {
    nixpkgs ? inputs.nixpkgs,
    system ? "x86_64-linux",
    users ? ["lpchaim"],
    extraModules ? [],
  }:
    nixpkgs.lib.nixosSystem {
      inherit specialArgs system;
      modules =
        [
          (osRoot + /modules)
          (osRoot + /configs/${host})
          ({config, ...}: {
            networking.hostName = lib.mkDefault host;
            home-manager = {
              extraSpecialArgs = specialArgs // {osConfig = config;};
              sharedModules = [(homeRoot + /modules)];
              users = lib.genAttrs users (user: homeRoot + /configs/${user}.nix);
            };
          })
        ]
        ++ extraModules;
    };
in {
  flake.nixosConfigurations = {
    desktop = mkNixos "desktop" {};
    laptop = mkNixos "laptop" {};
    raspberrypi = mkNixos "raspberrypi" {
      nixpkgs = inputs.nixpkgs-unstable-small;
      system = "aarch64-linux";
    };
  };
}
