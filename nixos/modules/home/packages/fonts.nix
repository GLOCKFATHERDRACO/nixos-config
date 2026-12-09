{pkgs, ...}: {
  home.packages = with pkgs; [
    adwaita-fonts
    nerd-fonts.jetbrains-mono
  ];
}
