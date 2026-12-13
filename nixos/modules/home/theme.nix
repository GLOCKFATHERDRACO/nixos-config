{lib, ...}: {
  options.userTheme.monoFont = lib.mkOption {
    type = lib.types.str;
    default = "JetBrainsMono Nerd Font";
    description = "The font family for the terminal and the editor";
  };
}
