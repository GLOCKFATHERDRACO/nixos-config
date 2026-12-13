{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.security.gpg {
    # rbw owns the ssh agent
    programs.gnupg.agent.enable = true;
  };
}
