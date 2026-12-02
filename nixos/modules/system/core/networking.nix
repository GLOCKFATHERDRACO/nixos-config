{
  networking = {
    # -- kill dhcp daemon (systemd-resolved handles DNS)
    useDHCP = false;
    dhcpcd.enable = false;

    # -- firewall
    nftables.enable = true;

    # -- network manager
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
      wifi = {
        backend = "wpa_supplicant"; # change to "iwd" if you feel like it
        macAddress = "random";
      };
    };

    # -- wifi (if iwd backend)
    # wireless.iwd.enable = true;
  };

  # -- dns
  services.resolved = {
    enable = true;
    settings.Resolve = {
      # -- all system queries go through the local validating resolver
      DNS = ["127.0.0.1:5053"];
      DNSOverTLS = "false";
      DNSSEC = "false";
      Domains = ["~."];
      FallbackDNS = [];
      LLMNR = "false";
    };
  };
}
