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

    # -- the tunnel never touches DNS: resolved and unbound stay the only
    # -- resolver chain, so nothing here names a nameserver for the link
    vpn = {
      enable = mkOption {
        type = types.bool;
        default = false;
        description = "Bring up the WireGuard tunnel on this host.";
      };

      endpoint = mkOption {
        type = types.str;
        example = "vpn.example.com:51820";
        description = "Peer endpoint as `host:port`. A literal IP avoids a boot-time resolution race.";
      };

      publicKey = mkOption {
        type = types.str;
        example = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
        description = "The server's public key. Not secret.";
      };

      addresses = mkOption {
        type = types.listOf types.str;
        example = ["10.8.0.2/32"];
        description = "Addresses assigned to this host on the tunnel.";
      };

      allowedIPs = mkOption {
        type = types.listOf types.str;
        default = ["10.8.0.0/24"];
        example = ["0.0.0.0/0"];
        description = "Prefixes routed into the tunnel. `0.0.0.0/0` makes this a full tunnel.";
      };

      dnsZone = mkOption {
        type = types.nullOr types.str;
        default = null;
        example = "vpn.example";
        description = "Internal zone the VPN's resolver answers, forwarded by unbound rather than set on the link.";
      };

      dnsServers = mkOption {
        type = types.listOf types.str;
        default = [];
        example = ["10.8.0.1"];
        description = "Resolvers for `dnsZone`, reachable inside the tunnel.";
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
      }
      ++ lib.optional config.vpn.enable {
        assertion = config.vpn.endpoint != "" && config.vpn.publicKey != "";
        message = "vpn.enable requires vpn.endpoint and vpn.publicKey.";
      }
      ++ lib.optional (config.vpn.dnsZone != null) {
        assertion = config.vpn.dnsServers != [];
        message = "vpn.dnsZone is set but vpn.dnsServers is empty.";
      };
  };
}
