{ inputs, lib, config, pkgs, ... }: {
  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./invisible-networking.nix
    ./firefox.nix
  ];

  home-manager = {
    backupFileExtension = "back";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.arseniy = import ../../home-manager/arseniy.nix;
    users.mrcoolcola = import ../../home-manager/mrcoolcola.nix;
  };
}    
