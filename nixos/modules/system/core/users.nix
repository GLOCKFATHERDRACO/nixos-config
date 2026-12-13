{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.nushell.enable = true;

  security.sudo.execWheelOnly = true;

  users.users = lib.genAttrs config.system.allUsers (username: {
    isNormalUser = true;
    description = username;
    shell = pkgs.nushell;
    extraGroups =
      ["networkmanager" "tss"]
      ++ lib.optional (builtins.elem username config.system.admin) "wheel";
  });
}
