{
  lib,
  osConfig,
  pkgs,
  ...
}: {
  config = lib.mkIf osConfig.system.music {
    programs.mpv = {
      enable = true;

      # -- wayland output, no on-screen clutter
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
  };
}
