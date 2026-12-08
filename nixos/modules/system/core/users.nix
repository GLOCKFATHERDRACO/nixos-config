{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.fish.enable = true;

  security.sudo.execWheelOnly = true;

  users.users = lib.genAttrs config.system.allUsers (username: {
    isNormalUser = true;
    description = username;
    shell = pkgs.fish;
    extraGroups =
      ["networkmanager" "tss"]
      ++ lib.optional (builtins.elem username config.system.admin) "wheel";
  });
}
