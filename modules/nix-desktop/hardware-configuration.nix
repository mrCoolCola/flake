{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-label/NixOS-Root";
      fsType = "ext4";
      options = [ "noatime" ];
    };
    "/boot" = {
      device = "/dev/disk/by-uuid/E966-A98D";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
    "/data" = {
      device = "/dev/disk/by-uuid/2051d3c9-bd33-475a-9cf3-d2ec316e5ae9";
      fsType = "btrfs";
      neededForBoot = true; # sops keys are stored there
      options = [ "x-systemd.automount" "x-systemd.mount-timeout=5s" "noatime" "compress=zstd:1" "x-gvfs-show"];
    };
    "/home" = {
      device = "/dev/disk/by-label/NixOS-Home";
      fsType = "ext4";
      options = [ "noatime" ];
    };
  };

  boot = {
    tmp.cleanOnBoot = true;
    initrd = {
      availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
      kernelModules = [ "cryptd" "usb_storage" ];
      luks.devices = {
        cryptroot = {
          device = "/dev/disk/by-uuid/944345a3-f570-4b9a-9106-983992111bd1";
          allowDiscards = true;
          keyFileSize = 4096;
          keyFileTimeout = 5;
          # fallbackToPassword = true; is implied by systemd stage 1
          # pinning to /dev/disk/by-id/usbkey works
          keyFile = "/dev/disk/by-id/usb-Kingston_DataTraveler_G3_00142238268CC0A0651D0AF5-0:0";
        };
        crypthome = {
          device = "/dev/disk/by-uuid/bd8f252e-30a0-41e7-b41c-ab083e8bd166";
          allowDiscards = true;
          keyFileSize = 4096;
          keyFileTimeout = 5;
          keyFile = "/dev/disk/by-id/usb-Kingston_DataTraveler_G3_00142238268CC0A0651D0AF5-0:0";
        };
      };
    };
    extraModulePackages = [ ];
    resumeDevice = "/dev/disk/by-label/NixOS-Swap";
  };

  swapDevices = [
   { device = "/dev/disk/by-label/NixOS-Swap"; }
  ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp6s0.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlp5s0.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  hardware = {
    cpu.amd.updateMicrocode = true;
    xpadneo.enable = true;
    xone.enable = true;
    i2c.enable = true;
    steam-hardware.enable = true;
    bluetooth = {
      enable = true;
      #powerOnBoot = true;
      package = pkgs.bluez-experimental;
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
          Experimental = true;
          #AutoEnable = true;
          ControllerMode = "bredr";
        };
      };
    };
  };

  systemd.network = {
    links = {
      "10-dlink" = {
        matchConfig.PermanentMACAddress = "ec:9a:0c:13:96:9f";
        linkConfig.Name = "dlink";
      };
      "20-lan" = {
        matchConfig.PermanentMACAddress = "74:56:3c:fe:11:d1";
        linkConfig.Name = "lan";
      };
      "30-wlan" = {
        matchConfig.PermanentMACAddress = "5c:e4:2a:19:3b:fb";
        linkConfig.Name = "wlan";
      };
    };
    networks = {
      "10-lan" = {
        matchConfig.Name = "lan";
        networkConfig.DHCP = "yes";
        routes = [
          { Gateway = "_dhcp"; Metric = 10; }   # приоритетный
        ];
      };
      "20-dlink" = {
        matchConfig.Name = "dlink";
        networkConfig.DHCP = "yes";
        routes = [
          { Gateway = "_dhcp"; Metric = 20; }
        ];
      };
    };
  };
}
