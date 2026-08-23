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
    ./zerotier.nix
    ./avatar.nix
    ../common
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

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
    extraGroups = [ "networkmanager" "wheel" "vboxusers" "wireshark" config.services.kubo.group ];
    shell = pkgs.zsh;
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  services.udev.extraRules = ''
    ACTION=="add", ATTRS{idVendor}=="062a", ATTRS{idProduct}=="4101", ATTR{power/wakeup}="disabled"
  '';

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    eza
    syncthingtray
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    deltachat-desktop
    gnome-disk-utility
    kdePackages.kontact
    kdePackages.korganizer
    deno
    yt-dlp
    playerctl
    #rustdesk
    antimicrox
    openjdk25
    valent
    #dorion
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
    wineWow64Packages.staging
    gamescope
    dxvk
    nmap
    #(retroarch.withCores (cores: with cores; [
    #  #genesis-plus-gx
    #  #snes9x
    #  beetle-psx-hw
    #]))
    dunst
    halloy
  ];

  environment.xfce.excludePackages = with pkgs; [
    parole
    xfce4-terminal
    xfce4-notifyd
  ];
  services.gnome.gnome-keyring.enable = false;
  #virtualisation.virtualbox.host.enable = true;
  #virtualisation.virtualbox.host.enableExtensionPack = true;
  #virtualisation.virtualbox.guest.enable = true;
  #virtualisation.virtualbox.guest.dragAndDrop = true;

  security.polkit.enable = true;

  services.blueman.enable = true;

  system.stateVersion = "25.11";

  services.xserver.videoDrivers = [ "nvidia" ];

  programs.zsh.enable = true;
  programs.steam.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    # extraPackages оставляем пустыми или добавляем только то, что нужно для Intel.
    # Для ускорения видео на Intel можно добавить intel-media-driver.
    extraPackages = with pkgs; [
      intel-media-driver # VA-API драйвер для современных Intel (полезно для браузеров и видео)
    ];
  };

  # 4. Основная конфигурация NVIDIA для Optimus (PRIME Offload).
  hardware.nvidia = {
    # Режим Modesetting обязателен.
    modesetting.enable = true;

    # Управление питанием (рекомендуется для ноутбуков, но требует настройки).
    powerManagement.enable = true;
    # finegrained = false; # Обычно false для ноутбуков.

    # Использовать открытый модуль ядра? (только для Turing+ и осторожно, может быть нестабильно).
    open = false;

    # Включить nvidia-settings.
    nvidiaSettings = true;

    # --- БЛОК PRIME (самое важное) ---
    prime = {
      # Включаем поддержку offload (рендеринг на NVIDIA по запросу).
      offload = {
        enable = true;
        # Автоматически добавить скрипт 'nvidia-offload' в systemPackages.
        enableOffloadCmd = true;
      };

      # !!! ВАЖНО: нужно указать Bus ID ваших видеокарт !!!
      # Как их узнать:
      # Запустите 'lspci | grep VGA' и 'lspci | grep "3D Controller"'.
      # Вы увидите строки вида: "00:02.0 VGA compatible controller: Intel Corporation ..."
      # и "01:00.0 3D controller: NVIDIA Corporation ..."
      # Bus ID для конфига записывается так: "PCI:0:2:0" (для Intel) и "PCI:1:0:0" (для NVIDIA).
      # (Двоеточия в номере шины заменяются на двоеточия, точка заменяется на двоеточие).
      intelBusId = "PCI:0:2:0";  # Пример, УЗНАЙТЕ СВОЙ через lspci!
      nvidiaBusId = "PCI:1:0:0"; # Пример, УЗНАЙТЕ СВОЙ через lspci!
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
  environment.variables.QT_QPA_PLATFORMTHEME = "qt5ct";
}
