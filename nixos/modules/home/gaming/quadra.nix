{
  inputs,
  lib,
  osConfig,
  pkgs,
  ...
}: {
  config = lib.mkIf osConfig.system.roblox {
    home.packages = [
      inputs.quadra.packages.${pkgs.stdenv.hostPlatform.system}.quadra
    ];
  };
}
