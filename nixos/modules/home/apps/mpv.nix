{
  lib,
  osConfig,
  pkgs,
  ...
}:
lib.isEnabled osConfig "mpv" {
  programs.mpv = {
    enable = true;

    # wayland, no clutter
    config = {
      vo = "gpu-next";
      gpu-context = "wayland";
      hwdec = "auto";
      osc = false;
      osd-bar = false;
    };

    defaultProfiles = ["high-quality"];

    scripts = with pkgs; [
      mpvScripts.mpv-osc-modern
      mpvScripts.thumbfast
    ];
  };
}
