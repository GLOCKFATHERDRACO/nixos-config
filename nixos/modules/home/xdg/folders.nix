{
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    projects = "$HOME/Documents/Projects";

    extraConfig = {
      WALLPAPERS = "$HOME/Pictures/Wallpapers";
      SCREENSHOTS = "$HOME/Pictures/Screenshots";
      RECORDINGS = "$HOME/Videos/Recordings";
    };

    # -- bloat
    publicShare = null;
    templates = null;
  };
}
