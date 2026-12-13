{config, ...}: {
  programs.nh = {
    enable = true;
    flake = config.system.dotfiles;

    # garbage day
    clean = {
      enable = true;
      extraArgs = "--optimise";
    };
  };
}
