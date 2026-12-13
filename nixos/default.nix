{
  config,
  lib,
  pkgs,
  stateVersion,
  ...
}: {
  imports = [./options.nix] ++ lib.listModules ./modules/system;

  config.home-manager.users = lib.genAttrs config.system.allUsers (_: {
    home = {
      inherit stateVersion;
      packages = config.system.userPackages pkgs;
    };
    imports = lib.listModules ./modules/home;
  });
}
