{pkgs, ...}:{
  nixpkgs.config = {
    allowUnfree = true;
  };

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
      "recursive-nix"
      "ca-derivations"
    ];

    auto-optimise-store = true;

    warn-dirty = false;
  };

  programs.nix-ld = {
    enable = true;

    libraries = with pkgs; [
          # GNU toolchain runtime
          stdenv.cc.cc
          gcc
          glibc

          # Compression
          zlib
          bzip2
          xz
          zstd

          # SSL/TLS
          openssl

          # Terminal support
          ncurses
          readline

          # XML / FFI
          expat
          libffi

          # UUID and common system libraries
          util-linux

          # Database
          sqlite

          # ICU (Unicode support)
          icu

          # USB
          libusb1

          # ELF utilities
          elfutils

          # Networking
          curl

          # Font rendering (many GUI apps depend on these)
          fontconfig
          freetype
    ];
  };
}
