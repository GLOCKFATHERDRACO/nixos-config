{
  system = {
    users = ["gfd"];
    admin = ["gfd"];

    locale = "en_US.UTF-8";
    timezone = "Europe/Vienna";
    dotfiles = "/home/gfd/nixos-config";

    librewolf = true;
    discord = true;
    pearDesktop = true;
    mpv = true;
    obs = true;
    zed = true;
    quadra = true;

    gaming = true;
    virtualization = true;

    userPackages = pkgs:
      with pkgs; [
        android-tools
        opencode
        steamguard-cli
        audacity
        libreoffice
        papers
      ];
  };

  security = {
    firewall = true;
    sshd = true;
    gpg = true;
  };

  git = {
    branch = "main";
    email = "161503241+glockfatherdraco@users.noreply.github.com";
    key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBcpyUZp7xVBVdMAF7CR71vaxpNSuQ9Xusgc8LXGFjIk";
    username = "glockfatherdraco";
    hosts = [
      "codeberg.org"
      "github.com"
      "gitlab.com"
    ];
  };
}
