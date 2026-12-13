# small helpers for things this config keeps repeating
{lib}: let
  inherit (builtins) attrNames readDir;
  inherit (lib) filter filterAttrs hasSuffix mkIf mkOption types;

  btrfsOptions = [
    "noatime"
    "compress=zstd"
    "discard=async"
  ];
in {
  # every nix file under a tree
  listModules = dir:
    filter (file: hasSuffix ".nix" (baseNameOf (toString file)))
    (lib.filesystem.listFilesRecursive dir);

  # every directory directly under a path
  listDirs = dir:
    attrNames (filterAttrs (_: type: type == "directory") (readDir dir));

  # bool option, off unless a host toggles it
  mkToggle = description:
    mkOption {
      type = types.bool;
      default = false;
      inherit description;
    };

  # home module that only runs when its system toggle is on
  isEnabled = conf: name: module:
    mkIf conf.system.${name} module;

  # btrfs defaults
  inherit btrfsOptions;

  subvolume = mountpoint: {
    inherit mountpoint;
    mountOptions = btrfsOptions;
  };
}
