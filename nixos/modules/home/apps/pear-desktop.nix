{
  lib,
  osConfig,
  ...
}:
lib.isEnabled osConfig "pearDesktop" {
  programs.pear-desktop = {
    enable = true;

    options = {
      tray = true;
      startingPage = "Library";
    };

    plugins = {
      disable-autoplay = {
        enable = true;
        applyOnce = true;
      };
      crossfade.enable = true;

      # looks
      in-app-menu.enable = true;
      compact-sidebar.enable = true;
      blur-nav-bar.enable = true;

      # google is evil
      do-not-track.enable = true;
      sponsorblock.enable = true;

      # discord/lastfm
      discord.enable = true;
      synced-lyrics.enable = true;
      scrobbler = {
        enable = true;
        scrobblers.lastfm.enable = true;
      };
    };
  };
}
