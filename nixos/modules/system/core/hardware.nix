{
  hardware.enableRedistributableFirmware = true;

  services = {
    fstrim.enable = true;
    fwupd.enable = true;

    # -- disk health
    smartd.enable = true;
    btrfs.autoScrub = {
      enable = true;
      interval = "monthly";
    };
  };

  zramSwap.enable = true;
}
