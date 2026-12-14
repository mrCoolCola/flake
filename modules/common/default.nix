{ ... }: {
  imports = [
    ./printing.nix
    ./openssh.nix
    ./fonts.nix
    ./nvim.nix
    ./avahi.nix
    ./xdg-portals.nix
    ./nix.nix
    ./pihole.nix
    ./thumbnailers.nix
    ./networking
    ./appimage.nix
    ./smartd.nix
    ./steam.nix
    ./appsets/office.nix
    ./appsets/fsociety.nix
  ];
}
