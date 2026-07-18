{ pkgs }:

pkgs.mkShell {

  packages = with pkgs; [

    #################
    ## Rust
    #################

    rustup

    cargo-watch

    cargo-edit

    cargo-expand

    bacon

    #################
    ## Go
    #################

    go

    gopls

    delve

    #################
    ## Python
    #################

    python313

    uv

    poetry

    #################
    ## Node
    #################

    nodejs_24

    pnpm

    bun

    #################
    ## C/C++
    #################

    clang

    cmake

    ninja

    pkg-config

    #################
    ## Nix
    #################

    nixd

    nil

    nixfmt-rfc-style

  ];
}
