{pkgs, config, ...}:{
  services.xserver = {
    excludePackages = with pkgs; [
      xterm
    ];
    videoDrivers = [ "nvidia" ];
    enable = true;
    exportConfiguration = true;
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        dmenu #application launcher most people use
      ];
    };
    xkb = {
      layout = "us,ru";
      options = "grp:alt_shift_toggle";
    };
  };

  services.libinput = { 
    enable = true;
    mouse.accelProfile = "adaptive";
    mouse.accelSpeed = "-0.5";
    mouse.scrollMethod = "twofinger";
    touchpad = {
      accelProfile = "adaptive";
      accelSpeed = "-0.5";
      scrollMethod = "twofinger";
      tapping = true;
    };
  };

  # Enable OpenGL
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    # Enable the Nvidia settings menu,
    # accessible via `nvidia-settings`.
    nvidiaSettings = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
  };

  environment.variables = {
    LIBVA_DRIVER_NAME = "nvidia";
    # If used with Firefox
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };
}