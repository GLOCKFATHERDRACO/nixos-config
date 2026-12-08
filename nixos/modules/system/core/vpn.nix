{
  config,
  lib,
  ...
}: let
  cfg = config.vpn;

  fwMark = 51820;
  fullTunnel = builtins.elem "0.0.0.0/0" cfg.allowedIPs;
  rules = [
    "ip route replace default dev wg0 table ${toString fwMark}"
    "ip rule add not fwmark ${toString fwMark} table ${toString fwMark}"
    "ip rule add table main suppress_prefixlength 0"
    "ip route flush cache"
  ];

  unrules = [
    "ip rule del table main suppress_prefixlength 0"
    "ip rule del not fwmark ${toString fwMark} table ${toString fwMark}"
    "ip route flush table ${toString fwMark}"
    "ip route flush cache"
  ];

  script = cmds: lib.concatLines (map (cmd: "${cmd} || true") cmds);
in {
  config = lib.mkIf cfg.enable {
    networking.wireguard.interfaces.wg0 = {
      ips = cfg.addresses;

      privateKeyFile = "/var/lib/wireguard/wg0.key";
      generatePrivateKeyFile = true;

      fwMark = toString fwMark;

      peers = [
        {
          publicKey = cfg.publicKey;
          endpoint = cfg.endpoint;
          allowedIPs = cfg.allowedIPs;
          persistentKeepalive = 25;
        }
      ];

      dynamicEndpointRefreshSeconds = 60;
      allowedIPsAsRoutes = !fullTunnel;
      postSetup = lib.optionalString fullTunnel (script rules);
      preShutdown = lib.optionalString fullTunnel (script unrules);
    };

    boot.kernel.sysctl = lib.mkIf fullTunnel {
      "net.ipv4.conf.all.src_valid_mark" = 1;
    };

    networking.firewall.checkReversePath = "loose";
  };
}
