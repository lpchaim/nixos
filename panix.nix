{
  flags = {
    activationMode.perType = {
      homeConfigurations = "switch";
      nixosConfigurations = "boot";
    };
    localMachineHostname = "none";
    tags = ["default"];
  };
  fleet = let
    defaults = {
      tags = ["production" "all"];
      autoRollback = false;
      ssh = {
        username = "root";
        port = 22;
        disableStrictKeyChecking = false;
      };
      activationHooks = {
        pre = [''nix run nixpkgs#nvd -- diff /run/current-system "$PANIX_CLOSURE"''];
      };
    };
    withDefaults = config: defaults // config;
  in {
    main = {
      nixosConfigurations = {
        desktop = withDefaults {
          tags = defaults.tags ++ ["local" "personal" "default"];
        };
        laptop = withDefaults {
          tags = defaults.tags ++ ["local" "personal"];
        };
        raspberrypi = withDefaults {
          tags = defaults.tags ++ ["local" "server" "default"];
        };
      };
      homeConfigurations = {
        "lpchaim@steamdeck" = {
          machines.steamdeck = withDefaults {
            tags = defaults.tags ++ ["local" "personal"];
            ssh.username = "lpchaim";
          };
        };
      };
      packages = {
        "nixosConfigurations.raspberrypi.config.services.home-assistant.package" = {
          machines.raspberrypi = withDefaults {
            tags = defaults.tags ++ ["package"];
          };
        };
      };
    };
  };
}
