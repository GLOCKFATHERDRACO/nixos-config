{
  # everything goes through here
  services.hickory-dns = {
    enable = true;

    # no boot surprises
    validateConfig = true;

    settings = {
      # localhost only
      listen_addrs_ipv4 = ["127.0.0.1"];
      listen_addrs_ipv6 = [];

      zones = [
        {
          zone = ".";
          zone_type = "External";

          stores = {
            type = "forward";

            name_servers = [
              {
                ip = "1.1.1.1";
                connections = [
                  {
                    protocol = {
                      type = "tls";
                      server_name = "cloudflare-dns.com";
                    };
                  }
                ];
              }
              {
                ip = "1.0.0.1";
                connections = [
                  {
                    protocol = {
                      type = "tls";
                      server_name = "cloudflare-dns.com";
                    };
                  }
                ];
              }
              {
                ip = "9.9.9.9";
                connections = [
                  {
                    protocol = {
                      type = "tls";
                      server_name = "dns.quad9.net";
                    };
                  }
                ];
              }
              {
                ip = "149.112.112.112";
                connections = [
                  {
                    protocol = {
                      type = "tls";
                      server_name = "dns.quad9.net";
                    };
                  }
                ];
              }
            ];

            options = {
              # dnssec
              validate = true;

              # bogus answers
              deny_answers = [
                "0.0.0.0/8"
                "127.0.0.0/8"
                "169.254.0.0/16"
                "::1/128"
                "fe80::/10"
              ];

              # cache for an hour
              positive_max_ttl = 3600;
              negative_max_ttl = 3600;
            };
          };
        }
      ];
    };
  };
}
