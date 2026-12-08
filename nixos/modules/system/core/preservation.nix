{
  preservation = {
    enable = true;

    preserveAt."/persist" = {
      directories = [
        "/etc/NetworkManager/system-connections"
        # -- otherwise regenerated every boot (breaks ssh clients and tpm unlock)
        "/etc/ssh"
        "/var/lib/sbctl"
        "/var/lib/bluetooth"
        "/var/lib/containers"
        "/var/lib/libvirt"
        "/var/lib/nixos"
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
