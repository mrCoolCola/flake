# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, lib, config, pkgs, ... }:

{
  imports =
   [      
     ./hardware-configuration.nix
     ./syncthing.nix
     ./flatpak.nix
     ../common
     inputs.home-manager.nixosModules.home-manager
   ];

  home-manager = {
    backupFileExtension = "back";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.mrcoolcola = import ../../home-manager/mrcoolcola.nix;
  };

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_zen;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  #networking.proxy.default = "socks5://127.0.0.1:1080/";
  #networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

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
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "mrcoolcola";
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
    extraGroups = [ "networkmanager" "wheel" "vboxusers" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    # trusted-substituters = [
    #   "https://cache.soopy.moe"
    #   "https://hyprland.cachix.org"
    #   "https://nix-gaming.cachix.org"
    #   "https://unmojang.cachix.org"
    # ];
    # substituters = [
    #   "https://cache.soopy.moe"
    #   "https://hyprland.cachix.org"
    #   "https://nix-gaming.cachix.org"
    #   "https://unmojang.cachix.org"
    # ];
    # trusted-public-keys = [
    #   "hydra.soopy.moe:IZ/bZ1XO3IfGtq66g+C85fxU/61tgXLaJ2MlcGGXU8Q="
    #   "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    #   "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
    #   "unmojang.cachix.org-1:OfHnbBNduZ6Smx9oNbLFbYyvOWSoxb2uPcnXPj4EDQY="  
    # ];
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
     inputs.prismlauncher.packages.${pkgs.system}.prismlauncher
     kdePackages.kontact
     kdePackages.korganizer
     deno
     yt-dlp
     playerctl
     rustdesk
     antimicrox
     openjdk25
     valent
     dorion
     halloy
     killall
     wget
     jq
     ayugram-desktop
     git
     xarchiver
     byedpi
    #  p7zip
    #  p7zip-rar
     rar
     unrar
     xfce.xfce4-whiskermenu-plugin
     xfce.xfce4-sensors-plugin
     xfce.xfce4-xkb-plugin
     lm_sensors
     hddtemp
     fastfetch
     feishin
     lutris
     obsidian
     qbittorrent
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
     wineWowPackages.stagingFull
     gamescope
     dxvk
     nmap
     zenmap
     (retroarch.withCores (cores: with cores; [
       #genesis-plus-gx
       #snes9x
       beetle-psx-hw
     ]))
     dunst
     halloy
  ];

  environment.xfce.excludePackages = with pkgs; [
    xfce.parole
    xfce.xfce4-terminal
    xfce.xfce4-notifyd
  ];

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  virtualisation.virtualbox.guest.enable = true;
  virtualisation.virtualbox.guest.dragAndDrop = true;

  security.polkit.enable = true;

  services.blueman.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };

  system.stateVersion = "25.11";

  services.xserver.videoDrivers = [ "modesetting" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      # Required for modern Intel GPUs (Xe iGPU and ARC)
      intel-media-driver     # VA-API (iHD) userspace
      vpl-gpu-rt             # oneVPL (QSV) runtime

      # Optional (compute / tooling):
      intel-compute-runtime  # OpenCL (NEO) + Level Zero for Arc/Xe
      # NOTE: 'intel-ocl' also exists as a legacy package; not recommended for Arc/Xe.
      libvdpau-va-gl       # Only if you must run VDPAU-only apps
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";     # Prefer the modern iHD backend
    VDPAU_DRIVER = "va_gl";      # Only if using libvdpau-va-gl
    QT_QPA_PLATFORMTHEME = "gtk3";
  };

}
