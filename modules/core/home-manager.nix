{
  home-manager = {

    useGlobalPkgs = true;

    useUserPackages = true;

    users.nixos = import ../../home;
  };
}
