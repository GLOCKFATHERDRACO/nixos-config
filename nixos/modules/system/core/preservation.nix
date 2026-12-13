{
  # machine-id is restored in initrd
  fileSystems."/persist".neededForBoot = true;

  preservation = {
    enable = true;

    preserveAt."/persist" = {
      directories = [
        "/etc/NetworkManager/system-connections"
        "/var/lib/bluetooth"
        "/var/lib/containers"
        "/var/lib/libvirt"
        "/var/lib/nixos"
        "/var/lib/sbctl"
        "/var/lib/systemd"
        "/var/log"
      ];

      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
        }
      ];
    };
  };

  systemd.services.systemd-machine-id-commit.enable = false;
}
