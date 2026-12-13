{
  config,
  lib,
  osConfig,
  ...
}: let
  zedSettings = builtins.fromJSON (builtins.readFile ../../../dots/config/zed/settings.json);
in
  lib.isEnabled osConfig "zed" {
    programs.zed-editor = {
      enable = true;
      defaultEditor = true;

      extensions = [
        "git-firefly"
        "codebook"
        "path-server"
        "nix"
        "lua"
        "toml"
      ];

      userSettings =
        zedSettings
        // {
          buffer_font_family = config.userTheme.monoFont;
        };
    };
  }
