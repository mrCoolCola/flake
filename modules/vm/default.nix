{ config, pkgs, inputs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];
  nixpkgs.hostPlatform = "x86_64-linux";
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-lts;

  system.stateVersion = "27.05";
  users.users.vm = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "vm";
  };
  environment.systemPackages = with pkgs; [
    cowsay
    lolcat
    fastfetch
  ];
}