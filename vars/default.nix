args: {
  name.user = "lpchaim";
  name.full = "Luna Perroni";
  email.main = "lpchaim@proton.me";
  domain.main = "lpcha.im";
  timezone = "America/Sao_Paulo";
  flake.path = "~/.config/nixos";
  repo = rec {
    main = github;
    github = "https://github.com/lpchaim/nixos";
    tangled = "https://tangled.org/lpchaim/nix";
  };
  shell = "fish";
  wallpaper = ../assets/wallpaper.jpg;
  profilePicture = ../assets/profile-picture.png;

  hosts = import ./hosts.nix;
  kb = import ./kb.nix;
  locale = import ./locale.nix;
  networks = import ./networks;
  nix = import ./nix.nix args;
  ssh = import ./ssh.nix args;
}
