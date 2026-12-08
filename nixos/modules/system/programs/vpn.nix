{
  config,
  lib,
  ...
}: let
  cfg = config.vpn;

  fullTunnel = builtins.elem "0.0.0.0/0" cfg.allowedIPs;
  mark = "51820";
in {
  config = lib.mkIf cfg.enable {
    networking.wireguard.interfaces.wg0 = {
      ips = cfg.addresses;
      privateKeyFile = "/var/lib/wireguard/wg0.key";
      generatePrivateKeyFile = true;

      fwMark =
        if fullTunnel
        then mark
        else null;
      allowedIPsAsRoutes = !fullTunnel;

      peers = [
        {
          publicKey = cfg.publicKey;
          endpoint = cfg.endpoint;
          allowedIPs = cfg.allowedIPs;
          persistentKeepalive = 25;
        }
      ];

      postSetup = lib.optionalString fullTunnel ''
        ip route replace default dev wg0 table ${mark}
        ip rule add not fwmark ${mark} table ${mark} || true
        ip rule add table main suppress_prefixlength 0 || true
        ip route flush cache
      '';

      preShutdown = lib.optionalString fullTunnel ''
        ip rule del table main suppress_prefixlength 0 || true
        ip rule del not fwmark ${mark} table ${mark} || true
        ip route flush table ${mark} || true
        ip route flush cache || true
      '';
    };

    boot.kernel.sysctl = lib.mkIf fullTunnel {
      "net.ipv4.conf.all.src_valid_mark" = 1;
    };
  };
}
