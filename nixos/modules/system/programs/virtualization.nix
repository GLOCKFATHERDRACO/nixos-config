{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.system.virtualization {
    virtualisation = {
      podman = {
        enable = true;
        autoPrune.enable = true;
        dockerCompat = true;
      };
      libvirtd = {
        enable = true;
        onBoot = "ignore";
      };
    };

    programs.virt-manager.enable = true;
    systemd.services.libvirtd.wantedBy = lib.mkForce [];

    users.users = lib.genAttrs config.system.admin (_: {
      extraGroups = ["libvirtd"];
    });
  };
}
