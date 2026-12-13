{config, ...}: {
  programs.alacritty = {
    enable = true;

    settings = {
      # shell
      terminal.shell.program = "nu";
      selection.save_to_clipboard = true;

      # window
      window = {
        opacity = 0.90;
        dimensions = {
          columns = 120;
          lines = 26;
        };
        padding = {
          x = 8;
          y = 8;
        };
      };

      cursor.style.blinking = "On";

      font = {
        size = 10.0;
        normal.family = config.userTheme.monoFont;
      };
    };
  };
}
