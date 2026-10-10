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
    # fails to build ^^^
    # https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pihole-ftl.x86_64-linux
    ./syncthing.nix
    ./thumbnailers.nix
    ./networking
    ./appimage.nix
    ./smartd.nix
    ./appsets/office.nix
    ./appsets/fsociety.nix
  ];
}    
