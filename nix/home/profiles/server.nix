{
  config,
  lib,
  osConfig ? {},
  pkgs,
  ...
}: let
  cfg = config.my.profiles.server;
in {
  options.my.profiles.server =
    lib.mkEnableOption "server profile"
    // {default = osConfig.my.profiles.server or false;};
  config = lib.mkIf cfg {
    my = {
      cli.editors.neovim.enable = false;
      cli.extras.enable = false;
      development.enable = false;
      scripts.enable = false;
    };

    programs = {
      atuin.package = pkgs.channels.default.atuin;
      fish.generateCompletions = false;
      man.enable = false;
    };
  };
}
