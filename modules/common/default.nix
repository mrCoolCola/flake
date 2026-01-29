{ inputs, lib, config, pkgs, ... }: {
  imports = [  
    ./invisible-networking.nix
    ./firefox.nix
    ./printing.nix
    # ./variables.nix
  ];
}    
