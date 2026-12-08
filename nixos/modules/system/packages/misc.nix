{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # -- nix
    alejandra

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
    python3
    tldr
    pinentry-gnome3
  ];
}
