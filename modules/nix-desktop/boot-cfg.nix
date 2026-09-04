{ config, pkgs, lib, ... }:{
  imports =
    [ (let rev = "main"; in import (builtins.fetchTarball {
        url = "https://gitlab.com/VandalByte/darkmatter-grub-theme/-/archive/${rev}/darkmatter-grub-theme-${rev}.tar.gz";
        sha256 = "1i6dwmddjh0cbrp6zgafdrji202alkz52rjisx0hs1bgjbrbwxdj";
        }))
    ];

  #imports = [ lanzaboote.nixosModules.lanzaboote ];

  #boot.lanzaboote = {
  #  enable = true;
  #  pkiBundle = "/var/lib/sbctl";
  #  configurationLimit = 3;
  #};

  boot = {
    loader = {
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot"; # ← use the same mount point here.
      };
      grub = {
        efiSupport = true;
        device = "nodev";
        gfxmodeEfi = "1920x1080";
        gfxmodeBios = "1920x1080";
        gfxpayloadEfi = "1920x1080";
        gfxpayloadBios = "1920x1080";
        useOSProber = false;
        darkmatter-theme = {
          enable = true;
          style = "nixos";
          icon = "color";
          resolution = "1080p";
        };
        extraEntries = ''
          menuentry "Windows 7" --class windows --class os {
            insmod part_msdos
            insmod fat
            search --set=root --fs-uuid CF4E-60B8
            chainloader /EFI/BOOT/BOOTX64.EFI
          }
          menuentry "Manjaro" --class manjaro --class gnu --class gnu-linux --class os {
            insmod fat 
            search --set=root --fs-uuid 7B17-5BB5
            chainloader /EFI/Manjaro/grubx64.efi
          }
        '';
      };
    };

    plymouth = {
      enable = true;
      theme = "tech_a";
      themePackages = with pkgs; [
        # By default we would install all themes
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "tech_a" ];
        })
      ];
    };

    # Enable "Silent boot"
    consoleLogLevel = 3;

    initrd = {
      compressor = "zstd";
      compressorArgs = [ "-5" ];
      systemd.enable = true;
      verbose = false;
    };

    #binfmt.emulatedSystems = [
    #  "aarch64-linux"
    #  "riscv64-linux"
    #];

    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
      "nvidia_drm.modeset=1"
      "nvidia_drm.fbdev=1"
      "rd.driver.blacklist=nouveau"
      "kvm.enable_virt_at_load=0"
    ];

    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore;
    kernelModules = [ "v4l2loopback" "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "ntsync" "uinput" ];
    extraModulePackages = [ pkgs.linuxPackages.v4l2loopback ];

    extraModprobeConfig = ''
      options v4l2loopback video_nr=2 format=YU12,YU12 max_buffers=2 exclusive_caps=1,1 card_label=Phone width=1920 max_width=1920 height=1080 max_height=1080 debug=1
    '';            

    # Hide the OS choice for bootloaders.
    # It's still possible to open the bootloader list by pressing any key
    # It will just not appear on screen unless a key is pressed
    loader.timeout = 5;
  };
}
