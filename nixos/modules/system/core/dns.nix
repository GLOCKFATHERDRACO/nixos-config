{
  services = {
    dnscrypt-proxy = {
      enable = true;
      settings = {
        listen_addresses = ["127.0.0.1:5053"];
        server_names = ["cloudflare"];
        ipv4_servers = true;
        ipv6_servers = false;
        require_dnssec = false;
        bootstrap_resolvers = ["1.1.1.1:53" "9.9.9.9:53"];
        cache = false;
      };
    };

    unbound = {
      enable = true;
      resolveLocalQueries = false;
      enableRootTrustAnchor = true;
      settings = {
        server = {
          interface = ["127.0.0.1"];
          access-control = ["127.0.0.0/8 allow"];
          do-ip4 = true;
          do-ip6 = false;
          do-udp = true;
          do-tcp = true;
          qname-minimisation = true;
          prefetch = true;
          prefetch-key = true;
          serve-expired = true;
          serve-expired-ttl = 400;
          harden-dnssec-stripped = true;
          val-permissive-mode = false;
          do-not-query-localhost = false;
          edns-buffer-size = 1232;
        };
        forward-zone = [
          {
            name = ".";
            forward-addr = ["127.0.0.1@5053"];
            forward-first = false;
          }
        ];
      };
    };
  };

  systemd.services.unbound = {
    requires = ["dnscrypt-proxy.service"];
    after = ["dnscrypt-proxy.service"];
  };
}
