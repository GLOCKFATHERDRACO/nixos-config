{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.security.gpg {
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };
}
