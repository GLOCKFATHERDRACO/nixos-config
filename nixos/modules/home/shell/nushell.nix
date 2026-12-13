{osConfig, ...}: let
  dotfiles = toString osConfig.system.dotfiles;
in {
  programs.nushell = {
    enable = true;
    settings.show_banner = false;

    shellAliases = {
      check = "nix flake check ${dotfiles}";
      update = "nix flake update --flake ${dotfiles}";
      edit = "cd ${dotfiles}";

      home = "cd ~";
      cleartrash = "gio trash --empty";

      ll = "ls -la";
      la = "ls -a";

      restart = "sudo reboot";
      off = "sudo poweroff";

      # nh
      rebuild = "nh os switch";
      upgrade = "nh os switch --update";
      rollback = "nh os rollback";
      gens = "nh os info";
      clean = "nh clean all --optimise";
    };

    extraConfig = "fastfetch";
  };
}
