{ pkgs, ... }:{
  boot = {
    loader = {
      timeout = 5;
      systemd-boot.enable = true;
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot"; # ← use the same mount point here.
      };
    };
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
    resumeDevice = "/dev/dm-2";
    plymouth = {
      enable = false;
      theme = "tech_a";
      themePackages = with pkgs; [
        # By default we would install all themes
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "tech_a" ];
        })
      ];
    };
    consoleLogLevel = 4; # standart
    kernelParams = [
      "boot.shell_on_fail"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
      "nvidia-drm.modeset=1"
      "nvidia_drm.fbdev=1"
      "rd.driver.blacklist=nouveau"
      "kvm.enable_virt_at_load=0"
    ];

    # best version for my AMD Ryzen 5 3600 and nvidia prop drivers v470
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-lts-x86_64-v3;
    kernelModules = [ "v4l2loopback" "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "ntsync" "uinput" "kvm_amd" ];
    extraModulePackages = [ pkgs.linuxPackages.v4l2loopback ];

    extraModprobeConfig = ''
      options v4l2loopback video_nr=2 format=YU12,YU12 max_buffers=2 exclusive_caps=1,1 card_label=Phone width=1920 max_width=1920 height=1080 max_height=1080 debug=1
    '';
  };
}
