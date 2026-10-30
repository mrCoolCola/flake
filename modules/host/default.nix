{ inputs, config, pkgs, ... }:
{
  imports = [
    ./hardware.nix
    ./sops.nix
    # ./backup.nix

    ./services/jellyfin.nix
    ./services/qbittorrent.nix
    ./services/website.nix
    ./services/samba.nix
    ./services/ssh.nix
    ./services/photoprism.nix
    ./services/syncthing.nix
    ./services/bobert.nix
    ./services/radicale.nix
    ./services/irc.nix
    ./services/tor.nix # ports override

    ./services/docker/runtime.nix
    ./services/docker/teamspeak.nix
    ./services/docker/dispatcharr.nix
    # ./services/docker/metube.nix

    ../common/networking # i2pd, tor, yggdrasil, zt-one
    ./isonet.nix # access point
  ];
  boot = {
    # Use the GRUB 2 boot loader.
    loader.grub.enable = true;
    kernelPackages = pkgs.linuxPackages_latest;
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
  # Set your time zone.
  time.timeZone = "Europe/Moscow";
  networking = {
    hostName = "host";
    networkmanager.enable = true;
    nameservers = [ "9.9.9.9" "1.1.1.1" ];
    firewall = {
      enable = false;
      allowedTCPPorts = [ 80 22 ];
    };
  };
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchDocked = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandlePowerKey = "suspend";
    IdleAction = "ignore";
  };
  systemd.targets = {
    sleep.enable = false;
    suspend.enable = true;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
  };
  users.mutableUsers = true;
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPasswordFile = "../../secrets/host/users/user_hash";
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDCxigwIKLXRppmpxVM3+wOKHZzwyvpZWFspiSEwM7KwvHNcDMDcFi8l00IKrDVSo85QAQIhPKGhaI73tmEhrXuRwzPuptPUBTFUW0IwI/dy5VDx6+iA0c4L2EE8qg0VyCTrO8r80H7jUbDtcWvEF+z5e1NkGpJGVyiBhdSzxZI01oWAVDm28cu2jwNhyuQ+viVER/jLpVqY0bQTGgNbAnJnowBwOfaxilugeMSRgigLKsl6b0G6WuhgIS2UrFhMbpnIRBmY/5W0gA3HY9eOzimPOL1ljMltB0N+GCp4vQ4NYVO8hEKwLPgDjVyKp0r1azD40w10BWl7HEPzqihXRkO6ZQHW9gnooUHwuU89fhyK6SwvWrk3H+Lbp9Tshwddjhjb5nCnri2DCcfdAwhAacFlV+fx+2LNTfxl12FWV7/CV2LsfkLCRj/1QYOWAFU4IuXaXWH/PeeV7p4BJPsHfxt/uz35GbNyfkgG4F57PV1BSeZIx1Fy+CsImfNINhj4Ja+2yB9IpQUs0RIDbFlhf3U2EIJaj2s2VhjlSq+a180tKAEQh8DffzGPAWoHREBzX1Xxwlm13RRTqIzefm2/rEnasydODM7bo2r1AHCf9rwQylGv6vT4BM+CCqkyQz3oDaZBcCe5D6o2AWRqfU4K2KQ3TeUIBn4+j1XAOpaDhkomQ== arseniyshtaub@gmail.com"
    ];
  };
  users.users.root = {
    hashedPasswordFile = "../../secrets/host/users/root_hash";
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDCxigwIKLXRppmpxVM3+wOKHZzwyvpZWFspiSEwM7KwvHNcDMDcFi8l00IKrDVSo85QAQIhPKGhaI73tmEhrXuRwzPuptPUBTFUW0IwI/dy5VDx6+iA0c4L2EE8qg0VyCTrO8r80H7jUbDtcWvEF+z5e1NkGpJGVyiBhdSzxZI01oWAVDm28cu2jwNhyuQ+viVER/jLpVqY0bQTGgNbAnJnowBwOfaxilugeMSRgigLKsl6b0G6WuhgIS2UrFhMbpnIRBmY/5W0gA3HY9eOzimPOL1ljMltB0N+GCp4vQ4NYVO8hEKwLPgDjVyKp0r1azD40w10BWl7HEPzqihXRkO6ZQHW9gnooUHwuU89fhyK6SwvWrk3H+Lbp9Tshwddjhjb5nCnri2DCcfdAwhAacFlV+fx+2LNTfxl12FWV7/CV2LsfkLCRj/1QYOWAFU4IuXaXWH/PeeV7p4BJPsHfxt/uz35GbNyfkgG4F57PV1BSeZIx1Fy+CsImfNINhj4Ja+2yB9IpQUs0RIDbFlhf3U2EIJaj2s2VhjlSq+a180tKAEQh8DffzGPAWoHREBzX1Xxwlm13RRTqIzefm2/rEnasydODM7bo2r1AHCf9rwQylGv6vT4BM+CCqkyQz3oDaZBcCe5D6o2AWRqfU4K2KQ3TeUIBn4+j1XAOpaDhkomQ== arseniyshtaub@gmail.com"
    ];
  };
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.trusted-users = [ "user" ];
  environment.systemPackages = with pkgs; [
    cowsay
    fastfetch
    git
    nano
    screen
  ];
  environment.shellAliases = { nrs = "sudo nixos-rebuild switch --impure --flake ~user/nix_flake#host"; };
  system.stateVersion = "26.11";
}
