{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    gcc

    nixd
    nil

    wget
    curl
    zip
    unzip
    tree
    jq
    ripgrep
    fd
    eza
    bat
    fzf
    zoxide

    neovim

  ];
}
