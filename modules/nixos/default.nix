# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, lib, config, pkgs, ... }:

{
  imports = [      
    inputs.home-manager.nixosModules.home-manager
    ./hardware-configuration.nix
    ./flatpak.nix
    ./sops.nix
    ./avatar.nix
    ../common
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  home-manager = {
    backupFileExtension = "back";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.mrcoolcola = import ../../home-manager/mrcoolcola;
  };

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_zen;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;
  networking.firewall.enable = false;
  networking.extraHosts =
    ''
      192.168.0.17 cloud.rovio.com
      0.0.0.0 log-upload-os.hoyoverse.com
      0.0.0.0 overseauspider.yuanshen.com
    '';
  # Set your time zone.
  time.timeZone = "Europe/Moscow";

  # Select internationalisation properties.
  i18n.defaultLocale = "ru_RU.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the XFCE Desktop Environment.
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.displayManager.defaultSession = "xfce";
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mrcoolcola = {
    isNormalUser = true;
    description = "mrcoolcola";
    extraGroups = [ "networkmanager" "wheel" "vboxusers" "wireshark" config.services.kubo.group ];
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  services.udev.extraRules = ''
    # disable wakeup by usb mouse
    ACTION=="add", ATTRS{idVendor}=="062a", ATTRS{idProduct}=="4101", ATTR{power/wakeup}="disabled"
  '';

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    syncthingtray
    deltachat-desktop
    gnome-disk-utility
    kdePackages.kontact
    kdePackages.korganizer
    deno
    yt-dlp
    playerctl
    antimicrox
    valent
    halloy
    killall
    wget
    jq
    git
    xarchiver
    rar
    unrar
    lm_sensors
    hddtemp
    fastfetch
    feishin
    lutris
    obsidian
    blueman
    teamspeak6-client
    conky
    steam-run
    keepassxc
    sshfs
    tor-browser
    vlc
    alacritty
    tmux
    wineWow64Packages.staging
    gamescope
    dxvk
    nmap
    halloy
  ];

  environment.xfce.excludePackages = with pkgs; [
    parole
    xfce4-terminal
    xfce4-notifyd
  ];
 
  security.polkit.enable = true;

  services.blueman.enable = true;
  services.gnome.gnome-keyring.enable = false;
  
  system.stateVersion = "25.11";

  services.xserver.videoDrivers = [ "nvidia" ];

  programs.zsh.enable = true;
  programs.steam.enable = true;

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver 
      ];
    };
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = false;
      nvidiaSettings = true;
      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        intelBusId = "PCI:0:2:0"; 
        nvidiaBusId = "PCI:1:0:0"; 
      };
    };
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";     # Prefer the modern iHD backend
    VDPAU_DRIVER = "va_gl";      # Only if using libvdpau-va-gl
  };
  nixpkgs.config = {
    qt5 = {
      enable = true;
      platformTheme = "qt5ct"; 
    };
    qt6 = {
      enable = true;
      platformTheme = "qt6ct"; 
    };    
  };
}
