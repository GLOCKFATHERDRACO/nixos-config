{
  services = {
    # -- SUPER OPSEX BOIII
    dnscrypt-proxy = {
      enable = true;
      settings = {
        listen_addresses = ["127.0.0.1:5053"];
        server_names = [
          "cloudflare"
          "quad9-dnscrypt-ip4-filter-pri"
        ];
        require_nolog = false;
        bootstrap_resolvers = ["1.1.1.1:53" "9.9.9.9:53"];
        cache = false;
      };
    };

    # -- unbound setup
    unbound = {
      enable = true;
      resolveLocalQueries = false;
      settings = {
        server = {
          interface = ["127.0.0.1"];
          access-control = ["127.0.0.0/8 allow"];
          do-ip6 = false;
          do-not-query-localhost = false;

          # -- privacy
          hide-identity = true;
          hide-version = true;

          # -- cache
          prefetch = true;
          prefetch-key = true;
          serve-expired = true;
          serve-expired-ttl = 3600;
          serve-expired-client-timeout = 400;
          msg-cache-size = "16m";
          rrset-cache-size = "32m";
        };
        forward-zone = [
          {
            name = ".";
            forward-addr = ["127.0.0.1@5053"];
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
