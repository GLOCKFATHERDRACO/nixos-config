{
  # no dhcp
  networking.dhcpcd.enable = false;
  networking.networkmanager = {
    enable = true;
    wifi.macAddress = "random";

    # router dns is a lie
    connectionConfig = {
      "ipv4.ignore-auto-dns" = true;
      "ipv6.ignore-auto-dns" = true;
    };
  };

  # see dns.nix
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNS = ["127.0.0.1"];
      Domains = ["~."];
      LLMNR = "false";
    };
  };
}
