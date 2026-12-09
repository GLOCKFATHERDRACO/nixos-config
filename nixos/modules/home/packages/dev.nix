{pkgs, ...}: {
  home.packages = with pkgs; [
    # -- nix
    alejandra
    nixd

    # -- languages
    clang-tools
    rust-analyzer
    clang
    python3
    rustc
    cargo
    clippy

    # -- game
    godot-mono
  ];
}
