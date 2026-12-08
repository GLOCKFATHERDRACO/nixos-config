{
  system = {
    users = ["gfd"];
    admin = ["gfd"];

    locale = "en_US.UTF-8";
    timezone = "Europe/Vienna";
    dotfiles = "/home/gfd/nixos-config";

    bluetooth = true;
    gaming = false;
    virtualization = false;
    printing = true;
    roblox = false;

    userPackages = pkgs:
      with pkgs; [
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
