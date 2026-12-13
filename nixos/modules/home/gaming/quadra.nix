{
  lib,
  inputs,
  osConfig,
  pkgs,
  ...
}:
lib.isEnabled osConfig "quadra" {
  home.packages = [
    inputs.quadra.packages.${pkgs.stdenv.hostPlatform.system}.quadra
  ];
}
