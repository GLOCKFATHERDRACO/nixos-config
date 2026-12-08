{
  lib,
  osConfig,
  ...
}: let
  data = ../../../dots/config/librewolf;

  prefs = import (data + "/prefs.nix");
  bookmarks = import (data + "/bookmarks.nix");
  extensions = import (data + "/extensions.nix");
  search = import (data + "/search.nix");
in {
  config = lib.mkIf osConfig.system.browser {
    programs.librewolf = {
      enable = true;

      # -- my default profile
      profiles.home = {
        name = "home";
        isDefault = true;
        settings = prefs;
      };

      # -- policies: bookmarks, extensions and search engines
      policies = {
        Bookmarks = bookmarks;
        ExtensionSettings = extensions;
        SearchEngines = search;
      };
    };
  };
}
