{
  description = "NixOS";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager"; 
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    freesmlauncher = {
      url = "github:FreesmTeam/FreesmLauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    aerothemeplasma-nix = { url = "github:nyakase/aerothemeplasma-nix"; };
  };
  nixConfig = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    substituters = [
      "https://mirror.yandex.ru/nixos/" # bcz in Russia cache.nixos.org is blocked
      "https://nix-mirror.freetls.fastly.net"
      # "https://cache.xinux.uz" # for CachyOS kernel
    ];
    extra-trusted-public-keys = [
      "yazi.cachix.org-1:Dcdz63NZKfvUCbDGngQDAZq6kOroIrFoyO064uvLh8k="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "freesmlauncher.cachix.org-1:hX0BqSt13djXVbhagJ6toEEBA15xxZPWwKGpYksuiQ0="
      # "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
    ];
  };
  outputs = { 
    self,
    nixpkgs,
    home-manager,
    freesmlauncher, 
    sops-nix,
    aerothemeplasma-nix,
    # nix-cachyos-kernel,
    #os-prober-btrfs, 
    ...
  }@inputs: let
    inherit (self) outputs;
  in {
    nixosConfigurations = {
      nix-desktop = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs outputs;
          pkgs = import inputs.nixpkgs { 
            system = "x86_64-linux";
            # overlays = [ nix-cachyos-kernel.overlays.pinned ];
            config = {
              allowUnfree = true;
              nvidia.acceptLicense = true;
              permittedInsecurePackages = [
                "electron-36.9.5"
              ];
              packageOverrides = pkgs: with pkgs; {
                pidgin-with-plugins = pkgs.pidgin.override {
                  ## See available plugins: https://search.nixos.org/packages?type=packages&query=pidginPackages
                  plugins = with pkgs.pidginPackages; [ purple-discord ];
                };
              };
              qt5 = {
                enable = true;
                platformTheme = "qt5ct"; 
              };
              qt6 = {
                enable = true;
                platformTheme = "qt6ct"; 
              };  
            };
          };
        };
        modules = [
          ./modules/nix-desktop
          sops-nix.nixosModules.sops
        ];
      };
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./modules/nixos
          sops-nix.nixosModules.sops  
        ];
      };
      aero-vm = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs outputs;
          pkgs = import inputs.nixpkgs { 
            system = "x86_64-linux";
          }; 
        };
        modules = [
          ./modules/aero-vm
          aerothemeplasma-nix.nixosModules.aerothemeplasma-nix
        ];
      };
    };
  };
}
