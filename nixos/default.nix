{
  config,
  lib,
  pkgs,
  ...
}: let
  # -- recursively discover every nix module in a module tree
  modules = dir:
    lib.filter
    (file: lib.hasSuffix ".nix" (baseNameOf (toString file)))
    (lib.filesystem.listFilesRecursive dir);
in {
  imports = [./options.nix] ++ modules ./modules/system;

  config.home-manager.users = lib.genAttrs config.system.allUsers (_: {
    home = {
      stateVersion = config.system.stateVersion;
      packages = config.system.userPackages pkgs;
    };
    imports = [./modules/home];
  });
}
