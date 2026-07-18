{
  users.users.nixos = {
    isNormalUser = true;

    extraGroups = [
      "wheel"
      "docker"
    ];
  };
}
