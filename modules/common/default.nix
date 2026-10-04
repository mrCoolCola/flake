{ inputs, lib, config, pkgs, ... }: {
  imports = [  
    # ./firefox.nix
    ./printing.nix
    ./openssh.nix
    ./fonts.nix
    ./nvim.nix
    ./avahi.nix
    ./xdg-portals.nix
    ./nix.nix
    # ./pihole.nix
    ./syncthing.nix
    ./thumbnailers.nix
    ./networking
    ./appimage.nix
    ./smartd.nix
    ./appsets/office.nix
    ./appsets/fsociety.nix
  ];
}    
