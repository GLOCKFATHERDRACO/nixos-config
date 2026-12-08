{
  networking.networkmanager = {
    enable = true;
    wifi.macAddress = "random";
  };

  # -- dns
  services.resolved = {
    enable = true;
    settings.Resolve = {
      # -- every query goes to the local validating resolver
      DNS = ["127.0.0.1"];
      Domains = ["~."];
      FallbackDNS = [];
      DNSSEC = "false"; # > unbound validates
      LLMNR = "false";
    };
  };
}
