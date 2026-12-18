let
  enUs = "en_US.UTF-8";
  ptBr = "pt_BR.UTF-8";
in {
  default = enUs;
  locales = [
    "C.UTF-8/UTF-8"
    "${enUs}/UTF-8"
    "${ptBr}/UTF-8"
  ];
  lcEnv = {
    LC_ADDRESS = ptBr;
    LC_COLLATE = ptBr;
    LC_CTYPE = ptBr;
    LC_MEASUREMENT = ptBr;
    LC_MESSAGES = enUs;
    LC_MONETARY = ptBr;
    LC_NAME = ptBr;
    LC_NUMERIC = ptBr;
    LC_PAPER = ptBr;
    LC_TELEPHONE = ptBr;
    LC_TIME = ptBr;
  };
}
