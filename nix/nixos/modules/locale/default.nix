{self, ...}: {
  time = {
    timeZone = self.vars.timezone;
    hardwareClockInLocalTime = false;
  };
  i18n = let
    inherit (self.vars) locale;
  in {
    defaultLocale = locale.default;
    extraLocales = locale.locales;
    extraLocaleSettings = locale.lcEnv;
  };
  console.useXkbConfig = true; # use xkb.options in tty.
  services.xserver.xkb = {
    inherit (self.vars.kb.default) layout options variant;
  };
}
