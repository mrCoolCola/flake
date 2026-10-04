{ config, pkgs, lib, ... }: let 
  oldbios-grub-theme = pkgs.fetchFromGitHub {
    owner = "Blaysht";
    repo = "grub_bios_theme";
    rev = "035554c30df6a10158a5a71acfbc4975045fc7ac";
    sha256 = "sha256-kYcEMCV9ipwPGgfAwOtFgYO4eHZxkUS97tOr0ft4rUE=";
  };
in {
  boot = {
    loader = {
      timeout = 5;
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot"; # ← use the same mount point here.
      };
      # grub = {
      #   efiSupport = true;
      #   device = "nodev";
      #   gfxmodeEfi = "1920x1080";
      #   gfxmodeBios = "1920x1080";
      #   gfxpayloadEfi = "1920x1080";
      #   gfxpayloadBios = "1920x1080";
      #   memtest86.enable = true;
      #   useOSProber = false;
      #   theme = oldbios-grub-theme + "/OldBIOS";
      #   extraEntries = ''
      #     menuentry "Windows 7" --class windows --class os {
      #       insmod part_msdos
      #       insmod fat
      #       search --set=root --fs-uuid CF4E-60B8
      #       chainloader /EFI/BOOT/BOOTX64.EFI
      #     }
      #   '';
      # };
    };
    loader.systemd-boot.enable = true;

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

    initrd = {
      compressor = "zstd";
      compressorArgs = [ "-5" ];
      systemd.enable = true;
      verbose = true;
    };

    consoleLogLevel = 4; # standart

    kernelParams = [
      "boot.shell_on_fail"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
      "nvidia_drm.modeset=1"
      "nvidia_drm.fbdev=1"
      "rd.driver.blacklist=nouveau"
      "kvm.enable_virt_at_load=0"
    ];

    kernelModules = [ "v4l2loopback" "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "ntsync" "uinput" "kvm_amd" ];
    extraModulePackages = [ pkgs.linuxPackages.v4l2loopback ];

    extraModprobeConfig = ''
      options v4l2loopback video_nr=2 format=YU12,YU12 max_buffers=2 exclusive_caps=1,1 card_label=Phone width=1920 max_width=1920 height=1080 max_height=1080 debug=1
    '';
  };
}
