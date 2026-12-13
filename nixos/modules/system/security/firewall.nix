{config, ...}: {
  networking = {
    nftables.enable = config.security.firewall;
    firewall.enable = config.security.firewall;
  };
}
