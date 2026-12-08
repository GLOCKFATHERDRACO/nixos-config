{
  config,
  lib,
  osConfig,
  pkgs,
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
        "d2"
        "nix"
        "lua"
        "toml"
      ];

      # -- language servers
      extraPackages = with pkgs; [
        nixd
        clang-tools
        biome
        rust-analyzer
      ];

      # -- `//` is a shallow merge: a nested override here would replace a whole
      # -- table from settings.json, so only top-level keys are safe to set
      userSettings =
        zedSettings
        // {
          buffer_font_family = config.userTheme.monoFont;
        };
    };
  };
}
