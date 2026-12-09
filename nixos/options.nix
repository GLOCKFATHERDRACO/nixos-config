{
  config,
  lib,
  ...
}: let
  inherit (lib) mkOption types;
in {
  options = {
    system = {
      users = mkOption {
        type = types.listOf types.str;
        example = ["gfd"];
        description = "Normal users declared by this host.";
      };

      admin = mkOption {
        type = types.listOf types.str;
        example = ["gfd"];
        description = "Subset of `system.users` granted extra privileges (wheel, libvirtd).";
      };

      allUsers = mkOption {
        type = types.listOf types.str;
        readOnly = true;
        default = lib.unique (config.system.users ++ config.system.admin);
        description = "`system.users` and `system.admin` combined and deduplicated.";
      };

      locale = mkOption {
        type = types.str;
        example = "en_US.UTF-8";
        description = "Default locale for this host.";
      };

      timezone = mkOption {
        type = types.str;
        example = "Europe/Vienna";
        description = "Time zone for this host.";
      };

      dotfiles = mkOption {
        type = types.str;
        example = "/home/gfd/nixos-config";
        description = "Absolute path to this flake's checkout, used by nh and the shell aliases.";
      };

      bluetooth = mkOption {
        type = types.bool;
        description = "Enable bluetooth.";
      };

      gaming = mkOption {
        type = types.bool;
        description = "Enable steam, gamemode, gamescope and the gaming packages.";
      };

      printing = mkOption {
        type = types.bool;
        description = "Enable cups.";
      };

      # -- per-host app toggles: on by default, so a host opts out rather than
      # -- in and the first definition changes nothing
      browser = mkOption {
        type = types.bool;
        default = true;
        description = "Install LibreWolf for every user.";
      };

      chat = mkOption {
        type = types.bool;
        default = true;
        description = "Install the Discord client (nixcord) for every user.";
      };

      music = mkOption {
        type = types.bool;
        default = true;
        description = "Install pear-desktop and mpv for every user.";
      };

      recording = mkOption {
        type = types.bool;
        default = true;
        description = "Install OBS Studio for every user.";
      };

      editor = mkOption {
        type = types.bool;
        default = true;
        description = "Install the Zed editor for every user.";
      };

      roblox = mkOption {
        type = types.bool;
        description = "Install the Quadra launcher for every user.";
      };

      virtualization = mkOption {
        type = types.bool;
        description = "Enable podman (docker-compatible) and libvirtd.";
      };

      userPackages = mkOption {
        type = types.functionTo (types.listOf types.package);
        example = lib.literalExpression "pkgs: [pkgs.curl]";
        description = "Extra user packages, installed through Home Manager for every user.";
      };
    };

    security = {
      firewall = mkOption {
        type = types.bool;
        description = "Enable the nftables firewall.";
      };

      sshd = mkOption {
        type = types.bool;
        description = "Enable openssh with key-only logins for all users.";
      };

      gpg = mkOption {
        type = types.bool;
        description = "Enable the gpg agent with ssh support.";
      };
    };

    git = {
      username = mkOption {
        type = types.str;
        description = "Git user name.";
      };

      email = mkOption {
        type = types.str;
        description = "Git user email.";
      };

      key = mkOption {
        type = types.str;
        description = "SSH public key used for git/ssh signing and sshd. Empty disables signing.";
      };

      branch = mkOption {
        type = types.str;
        description = "Default branch for new repositories.";
      };

      hosts = mkOption {
        type = types.listOf types.str;
        example = ["github.com"];
        description = "Git hosts rewritten from https to ssh.";
      };
    };
  };

  config = {
    assertions =
      map (name: {
        assertion = builtins.elem name config.system.users;
        message = "system.admin contains `${name}', which is not listed in system.users.";
      })
      config.system.admin
      ++ lib.optional config.security.sshd {
        assertion = config.git.key != "";
        message = "security.sshd is enabled but git.key is empty, so sshd would start with no authorized keys.";
      };
  };
}
