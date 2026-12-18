{
  config,
  lib,
  osConfig ? {},
  pkgs,
  self,
  ...
}: let
  cfg = config.my.profiles.standalone;
  inherit (self.vars) locale;
in {
  options.my.profiles.standalone =
    lib.mkEnableOption "standalone/non-NixOS profile"
    // {default = osConfig == {};};

  config = lib.mkIf cfg {
    home.sessionVariables =
      locale.lcEnv
      // {
        BACKUP_EXTENSION = "backup";
        LANG = locale.default;
        LOCALE_ARCHIVE = "${config.i18n.glibcLocales}/lib/locale/locale-archive";
      };

    i18n.glibcLocales = osConfig.i18n.glibcLocales or pkgs.glibcLocales.override {
      allLocales = false;
      inherit (locale) locales;
    };

    targets.genericLinux.enable = true;

    programs.ssh.settings.local-standalone = lib.hm.dag.entryBefore ["local"] {
      header = "Host *.local";
      IdentityFile = ["~/.ssh/id_rsa"];
    };

    xdg.mime.enable = false;
    xdg.systemDirs.data = [
      "${config.home.homeDirectory}/.nix-profile/share/applications"
    ];

    stylix.targets = {
      gnome.enable = false;
      gtk.enable = false;
      kde.enable = false;
      hyprland.enable = false;
    };
  };
}
