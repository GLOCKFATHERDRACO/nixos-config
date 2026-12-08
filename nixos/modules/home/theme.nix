{lib, ...}: {
  # -- zed and alacritty
  options.userTheme.monoFont = lib.mkOption {
    type = lib.types.str;
    default = "JetBrainsMono Nerd Font";
    description = "Monospace font family for the terminal and the editor.";
  };
}
