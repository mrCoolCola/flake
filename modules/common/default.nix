{ inputs, lib, config, pkgs, ... }: {
  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./invisible-networking.nix
  ];

  # assuming you want home-manager set up the same for every system
  home-manager = {
    backupFileExtension = "back";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.arseniy = import ../../home-manager/arseniy.nix;
    users.mrcoolcola = import ../../home-manager/mrcoolcola.nix;

    programs.git = {
      enable = true;
      settings.user = {
        name  = "Supply12";
        email = "arseniyshtaub@gmail.com";
      };
    };
  };

}    
