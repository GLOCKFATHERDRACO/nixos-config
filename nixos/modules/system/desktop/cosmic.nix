{pkgs, ...}: {
  services = {
    displayManager.cosmic-greeter.enable = true;
    desktopManager.cosmic.enable = true;
  };

  # stuff nobody uses
  environment.cosmic.excludePackages = with pkgs; [
    cosmic-store
    cosmic-edit
    cosmic-reader
    cosmic-player
    cosmic-term
  ];
}
