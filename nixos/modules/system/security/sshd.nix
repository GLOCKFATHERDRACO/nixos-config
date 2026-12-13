{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.security.sshd {
    services.openssh = {
      enable = true;
      openFirewall = config.security.firewall;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        AllowUsers = config.system.allUsers;
        MaxAuthTries = 3;
        LoginGraceTime = "30s";
      };
    };

    users.users = lib.genAttrs config.system.allUsers (_: {
      openssh.authorizedKeys.keys = lib.optional (config.git.key != "") config.git.key;
    });
  };
}
