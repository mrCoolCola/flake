{lib, ...}:{
  imports = [
    ./flatpak.nix
    ./samba.nix
    ./syncthing.nix
    ./virtualisation.nix
    ./nixpkgs.nix
  ];
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}