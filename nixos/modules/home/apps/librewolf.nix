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
in
  lib.isEnabled osConfig "librewolf" {
    programs.librewolf = {
      enable = true;

      profiles.home = {
        name = "home";
        isDefault = true;
        settings = prefs;
      };

      # policies
      policies = {
        Bookmarks = bookmarks;
        ExtensionSettings = extensions;
        SearchEngines = search;
      };
    };
  }
