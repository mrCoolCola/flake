{
  description = "NixOS";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11"; # or stable, if that's your bag
    home-manager.url = "github:nix-community/home-manager"; # or pin to a release if you like
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    prismlauncher = {
      url = "github:diegiwg/prismlauncher-cracked";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ...}@inputs: let
    inherit (self) outputs;
  in {
    nixosConfigurations = {
      nix-desktop = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [./modules/nix-desktop];
      };
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [./modules/nixos];
      };
    };

    # as noted further up, I prefer merging the home-manager module directly into the host configuration
  };
}