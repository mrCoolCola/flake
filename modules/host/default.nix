{ inputs, config, pkgs, ... }:
{
  imports = [
    ./jellyfin.nix
    ./sops.nix
    ../common/networking/zerotier.nix
    ../common/networking/yggdrasil.nix
  ];
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_zen;
  };
  virtualisation.vmVariant = {
    # following configuration is added only when building VM with build-vm
    nixpkgs.system = "x86_64-linux";
    virtualisation = {
      memorySize = 4096;
      cores = 6;
      graphics = true;
    };
  };
  services = {
    openssh = {
      enable = true;
      settings.PasswordAuthentication = true;
    };
  };
  networking.firewall.allowedTCPPorts = [ 22 ];
  users.users.arseniy = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "123";
  };
  environment.systemPackages = with pkgs; [
    cowsay
  ];
  system.stateVersion = "26.11";
}