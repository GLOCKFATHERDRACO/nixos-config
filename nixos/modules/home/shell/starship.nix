{
  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../../../dots/config/starship/starship.toml);
  };
}
