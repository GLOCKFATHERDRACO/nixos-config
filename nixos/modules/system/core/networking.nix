{
  # -- kill dhcp
  networking.dhcpcd.enable = false;

  networking.networkmanager = {
    enable = true;
    wifi.macAddress = "random";

    # -- ignore router DNS so nothing bypasses the local chain
    connectionConfig = {
      "ipv4.ignore-auto-dns" = true;
      "ipv6.ignore-auto-dns" = true;
    };
  };

  # -- the dns setup is in dns.nix
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNS = ["127.0.0.1"];
      Domains = ["~."];
      FallbackDNS = [];
      LLMNR = "false";
    };
  };
}
