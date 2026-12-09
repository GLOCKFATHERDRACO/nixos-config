{pkgs, ...}: {
  home.packages = with pkgs; [
    # -- network
    curl
    croc
    wget
    whois
    yt-dlp

    # -- media
    ffmpeg
    unzip
    zip

    # -- utils
    file
    jq
    tldr
    pinentry-gnome3
  ];
}
