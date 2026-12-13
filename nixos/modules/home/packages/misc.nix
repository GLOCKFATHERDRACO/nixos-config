{pkgs, ...}: {
  home.packages = with pkgs; [
    # network
    xh
    croc
    wget
    whois
    yt-dlp

    # media
    ffmpeg
    unzip
    zip

    # utils
    file
    jaq
    tldr
    pinentry-gnome3
  ];
}
