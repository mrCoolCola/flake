{
  description = "NixOS";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager"; 
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    freesmlauncher = {
      url = "github:FreesmTeam/FreesmLauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    NixVirt = {
      # url = "https://flakehub.com/f/AshleyYakeley/NixVirt/*.tar.gz";
      url = "github:AshleyYakeley/NixVirt";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    aerothemeplasma-nix = { 
      url = "github:nyakase/aerothemeplasma-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bobert = {
      url = "github:mrCoolCola/bobert";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    droidpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    nix-on-droid = {
      url = "github:nix-community/nix-on-droid/release-24.05";
      inputs.nixpkgs.follows = "droidpkgs";
    };
  };
  nixConfig = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    substituters = [
      "https://mirror.yandex.ru/nixos/" # bcz in Russia cache.nixos.org is blocked
      "https://nix-mirror.freetls.fastly.net"
      "https://freesmlauncher.cachix.org" # freesmlauncher binary cache
      # "https://cache.xinux.uz" # for CachyOS kernel
    ];
    extra-trusted-public-keys = [
      # "yazi.cachix.org-1:Dcdz63NZKfvUCbDGngQDAZq6kOroIrFoyO064uvLh8k="
      # "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "freesmlauncher.cachix.org-1:hX0BqSt13djXVbhagJ6toEEBA15xxZPWwKGpYksuiQ0="
      # "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
    ];
  };
  outputs = { 
    self,
    nixpkgs,
    droidpkgs,
    home-manager,
    plasma-manager,
    freesmlauncher, 
    sops-nix,
    aerothemeplasma-nix,
    NixVirt,
    bobert,
    nix-on-droid,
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
            };
          };
        };
        modules = [
          ./modules/nix-desktop
          sops-nix.nixosModules.sops
          NixVirt.nixosModules.default
        ];
      };
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./modules/nixos
          sops-nix.nixosModules.sops  
        ];
      };
      host = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs outputs;
          pkgs = import inputs.nixpkgs { 
            system = "x86_64-linux";
          }; 
        };
        modules = [
          ./modules/host
          sops-nix.nixosModules.sops
          bobert.nixosModules.default
        ];
      };
      htpc = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./modules/htpc
        ];
      };
    };
    nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
      pkgs = import droidpkgs { system = "aarch64-linux"; };
      modules = [ ./modules/droid ];
    };
  };
}
