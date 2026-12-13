{lib, ...}: {
  fileSystems."/nix".neededForBoot = true;
  fileSystems."/persist".neededForBoot = true;

  disko.devices.disk.main = {
    type = "disk";
    device = lib.mkDefault "/dev/disk/by-id/nvme-CUSU_CV3500Q_512GB_70QL8A4Z25I2X0FZKJ3N";

    content = {
      type = "gpt";
      partitions = {
        ESP = {
          label = "EFI";
          type = "EF00";
          size = "2G";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = ["umask=0077"];
          };
        };

        root = {
          size = "100%";
          content = {
            type = "luks";
            name = "crypted";
            settings = {
              allowDiscards = true;
              bypassWorkqueues = true;
              crypttabExtraOpts = ["tpm2-device=auto"];
            };
            content = {
              type = "btrfs";
              extraArgs = ["-f"];
              subvolumes = {
                "/root" = lib.subvolume "/";
                "/nix" = lib.subvolume "/nix";
                "/home" = lib.subvolume "/home";
                "/persist" = lib.subvolume "/persist";
              };
            };
          };
        };
      };
    };
  };
}
