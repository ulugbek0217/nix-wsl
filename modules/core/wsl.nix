{ pkgs, ... }:

{
  wsl.enable = true;

  wsl.defaultUser = "nixos";

  system.activationScripts.nixos-wsl-exec-compat.text = ''
    mkdir -p /usr/bin

    ln -sf ${pkgs.coreutils}/bin/uname /usr/bin/uname || true
    ln -sf ${pkgs.coreutils}/bin/mkdir /usr/bin/mkdir || true
    ln -sf ${pkgs.coreutils}/bin/cp /usr/bin/cp || true
  '';
}
