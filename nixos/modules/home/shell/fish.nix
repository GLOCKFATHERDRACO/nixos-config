{
  config,
  osConfig,
  ...
}: {
  programs.fish = {
    enable = true;

    # -- all interactive init lives here, not split across modules
    interactiveShellInit = ''
      set -g fish_greeting
      fastfetch
    '';

    shellAliases = {
      # -- flake maintenance points at the checkout, which is the working tree
      check = "nix flake check ${osConfig.system.dotfiles}";
      update = "nix flake update --flake ${osConfig.system.dotfiles}";
      edit = "cd ${osConfig.system.dotfiles}";

      home = "cd ${config.home.homeDirectory}";
      cleartrash = "gio trash --empty";

      ll = "ls -lah";
      la = "ls -A";

      restart = "sudo reboot";
      off = "sudo poweroff";
    };
  };
}
