{ inputs, lib, config, pkgs, ... }: {
  imports = [  
    ./invisible-networking.nix
    ./firefox.nix
    ./printing.nix
    ./openssh.nix
    ./fonts.nix
    ./nvim.nix
    ./avahi.nix
    ./xdg-portals.nix
    ./nix.nix
    ./pihole.nix
    ./syncthing.nix
    ./thumbnailers.nix
    ./appimage.nix
    ./appsets/office.nix
    ./appsets/fsociety.nix
  ];
}    
