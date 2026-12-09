{
  config,
  lib,
  osConfig,
  ...
}: let
  zedSettings = builtins.fromJSON (builtins.readFile ../../../dots/config/zed/settings.json);
in {
  config = lib.mkIf osConfig.system.editor {
    programs.zed-editor = {
      enable = true;
      defaultEditor = true;

      # -- extensions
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
  };
}
