{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.security.firewall {
    networking = {
      nftables.enable = true;
      firewall.enable = true;
    };
  };
}
