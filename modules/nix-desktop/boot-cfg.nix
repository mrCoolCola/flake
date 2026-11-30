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
