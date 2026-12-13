{
  config,
  lib,
  ...
}: let
  inherit (lib) mkOption mkToggle types;
in {
  options = {
    system = {
      users = mkOption {
        type = types.listOf types.str;
        example = ["gfd"];
        description = "The people who live here";
      };

      admin = mkOption {
        type = types.listOf types.str;
        example = ["gfd"];
        description = "Users allowed to fuck up eveything";
      };

      allUsers = mkOption {
        type = types.listOf types.str;
        readOnly = true;
        default = lib.unique (config.system.users ++ config.system.admin);
        description = "@everyone";
      };

      locale = mkOption {
        type = types.str;
        example = "en_US.UTF-8";
        description = "Language and Locales";
      };

      timezone = mkOption {
        type = types.str;
        example = "Europe/Vienna";
        description = "Where the cock is ticking";
      };

      dotfiles = mkOption {
        type = types.str;
        example = "/home/gfd/nixos-config";
        description = "Path to this flake";
      };

      # opt-in per host
      bluetooth = mkToggle "Blueteeth";
      gaming = mkToggle "Steam and other gaming apps";
      printing = mkToggle "cups, for the printer that NEVER FUCKING WORKS";

      librewolf = mkToggle "LibreWolf";
      discord = mkToggle "Discord unfortunately";
      pearDesktop = mkToggle "YouTube Music, but pear";
      mpv = mkToggle "mpv, because it just works";
      obs = mkToggle "OBS Studio";
      zed = mkToggle "Zeditor";
      quadra = mkToggle "Quadra, for MY KIDS ofc";

      virtualization = mkToggle "Podman and libvirtd";

      userPackages = mkOption {
        type = types.functionTo (types.listOf types.package);
        example = lib.literalExpression "pkgs: [pkgs.xh]";
        description = "Extra packages per user";
      };
    };

    security = {
      firewall = mkToggle "nftables";
      sshd = mkToggle "SSH agent";
      gpg = mkToggle "GPG agent";
    };

    git = {
      username = mkOption {
        type = types.str;
        description = "Name on the commits";
      };

      email = mkOption {
        type = types.str;
        description = "Email on the commits";
      };

      key = mkOption {
        type = types.str;
        description = "SSH key for signing, empty disables it";
      };

      branch = mkOption {
        type = types.str;
        description = "Starting branch for new repos";
      };

      hosts = mkOption {
        type = types.listOf types.str;
        example = ["github.com"];
        description = "Hosts rewritten to ssh";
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
