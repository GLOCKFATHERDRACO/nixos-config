{
  hardware.enableRedistributableFirmware = true;

  services = {
    fwupd.enable = true;

    # watch the disks
    smartd.enable = true;
    btrfs.autoScrub = {
      enable = true;
      interval = "monthly";
    };
  };

  zramSwap.enable = true;
}
