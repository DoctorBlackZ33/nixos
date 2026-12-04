{ pkgs, ... }:
# do i really need this as system packages? sure it makes sense but i should keep this list small
{
  environment.systemPackages = with pkgs; [
    alejandra
    clang
    curl
    fd
    gcc
    git
    gnumake
    jq
    just
    killall
    nil
    nixd
    pkg-config
    ripgrep
    rsync
    tree
    unzip
    wget
  ];
}
