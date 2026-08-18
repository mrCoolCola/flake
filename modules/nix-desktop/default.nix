# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, lib, config, pkgs, ...  }:
{
  imports =
   [      
     ./hardware-configuration.nix
     ./boot-cfg.nix
     ./flatpak.nix
     ./custom-services.nix
    #  ./bebronix-branding.nix
     ../common
     ./virtualisation.nix
    #  ./obs.nix
     ./webcam.nix
     ./samba.nix
     ./sops.nix
     ./zerotier.nix
     ./sddm.nix
     inputs.home-manager.nixosModules.home-manager
   ];

  home-manager = {
    backupFileExtension = "back";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.arseniy = import ../../home-manager/arseniy.nix;
    sharedModules = [ inputs.sops-nix.homeManagerModules.sops ];
  };
  
  networking.extraHosts =
    ''
      127.0.0.1 cloud.rovio.com
      0.0.0.0 log-upload-os.hoyoverse.com
      0.0.0.0 overseauspider.yuanshen.com
    '';

  networking.hostName = "nix-desktop"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;

  networking.firewall = {
   enable = false;
   allowedTCPPorts = [ 9987 10011 30033 ]; # 30033 — порт файлов
   allowedUDPPorts = [ 9987 ];
  };

  # Set your time zone.
  time.timeZone = "Europe/Moscow";

  console.earlySetup = true;
  systemd.services.systemd-vconsole-setup.unitConfig.After = "local-fs.target";

  console = {
    font = "ter-v14n"; # Example: Terminus font, 24pt, normal
    packages = with pkgs; [ terminus_font ];
  };

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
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
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.arseniy = {
    isNormalUser = true;
    description = "Arseniy";
    extraGroups = [ "networkmanager" "wheel" "adbusers" "i2c" "dialout" "podman" "samba" "wireshark" config.services.kubo.group ];
    hashedPasswordFile = config.sops.secrets.password_hash.path;
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDCxigwIKLXRppmpxVM3+wOKHZzwyvpZWFspiSEwM7KwvHNcDMDcFi8l00IKrDVSo85QAQIhPKGhaI73tmEhrXuRwzPuptPUBTFUW0IwI/dy5VDx6+iA0c4L2EE8qg0VyCTrO8r80H7jUbDtcWvEF+z5e1NkGpJGVyiBhdSzxZI01oWAVDm28cu2jwNhyuQ+viVER/jLpVqY0bQTGgNbAnJnowBwOfaxilugeMSRgigLKsl6b0G6WuhgIS2UrFhMbpnIRBmY/5W0gA3HY9eOzimPOL1ljMltB0N+GCp4vQ4NYVO8hEKwLPgDjVyKp0r1azD40w10BWl7HEPzqihXRkO6ZQHW9gnooUHwuU89fhyK6SwvWrk3H+Lbp9Tshwddjhjb5nCnri2DCcfdAwhAacFlV+fx+2LNTfxl12FWV7/CV2LsfkLCRj/1QYOWAFU4IuXaXWH/PeeV7p4BJPsHfxt/uz35GbNyfkgG4F57PV1BSeZIx1Fy+CsImfNINhj4Ja+2yB9IpQUs0RIDbFlhf3U2EIJaj2s2VhjlSq+a180tKAEQh8DffzGPAWoHREBzX1Xxwlm13RRTqIzefm2/rEnasydODM7bo2r1AHCf9rwQylGv6vT4BM+CCqkyQz3oDaZBcCe5D6o2AWRqfU4K2KQ3TeUIBn4+j1XAOpaDhkomQ== arseniyshtaub@gmail.com" # content of authorized_keys file
      # note: ssh-copy-id will add user@your-machine after the public key
      # but we can remove the "@your-machine" part
    ];
    shell = pkgs.zsh;
  };

  environment.variables = {
    FREETYPE_PROPERTIES = "cff:no-stem-darkening=0 autofitter:no-stem-darkening=0";
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };

  services.udev.extraRules = ''
    KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
    # UDEV Rules for Micronucleus boards including the Digispark.
    ACTION=="add", SUBSYSTEM=="tty", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="0753", ENV{ID_MM_DEVICE_IGNORE}="1"
    # Разрешаем доступ к устройству всем пользователям и создаём ссылку ttyACM0
    SUBSYSTEM=="usb", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="0753", MODE="0660", GROUP="dialout", SYMLINK+="ttyACM0"
  '';

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  # List packages installed in system profile. To search, run:
  # $ nix ``search wget
  environment.systemPackages = with pkgs; [
    busybox
    unzip
    lsof
    kdePackages.qqc2-desktop-style
    kdePackages.plasma-integration
    libusb-compat-0_1 
    xfce4-taskmanager
    arduino-core
    arduino-ide
    micronucleus
    pince
    blobdrop
    udiskie
    sshfs
    zip
    unzip
    davfs2
    deltachat-desktop
    thunderbird
    wget
    #logmein-hamachi
    #haguichi
    libwebp
    git
    wireplumber
    #pantum-driver
    libreoffice-qt6-fresh
    cheese
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-libav
    v4l-utils
    distrobox
    signal-desktop
    trash-cli
    xdotool
    xclip
    neovim
    kbd
    blueman
    bc
    qimgv
    steam-run
    rofimoji
    #libsForQt5.breeze-qt5
    nwg-look
    xfce4-screenshooter
    picom     
    dunst
    nemo
    rofi
    polybar
    #sbctl
    #pegasus-frontend
    droidcam
    conky
    kitty
    fastfetch
    git
    ayugram-desktop
    tmux
    ffmpeg_6-full
    pkgs.oh-my-zsh
    pkgs.zsh
    pkgs.zsh-completions
    pkgs.zsh-powerlevel10k
    pkgs.zsh-syntax-highlighting
    pkgs.zsh-history-substring-search
    bash
    keepassxc
    qbittorrent
    feishin
    wineWow64Packages.staging
    playerctl
    xdg-utils
    killall
    networkmanagerapplet
    bat
    eza
    mangohud
    pavucontrol
    kdePackages.ark
    android-tools
    setxkbmap
    cifs-utils
    gvfs
    bluez
    efibootmgr
    #obsidian
    eza
    vlc
    gparted
    soteria
    glib
    polkit
    pamixer
    unrar
    gamemode
    qpwgraph
    dateutils
    viu
    imagemagick
    jq
    util-linux
    jdk25    
    openssl
    kdePackages.kate
    btop
    ddcutil
    #xclicker
    p7zip
    power-profiles-daemon
    lm_sensors
    qalculate-qt
    kdePackages.qt6ct
    kdePackages.kdeconnect-kde
    xorgserver
    xinit
    xf86-input-evdev
    xf86-input-synaptics
    xf86-input-libinput
    xf86-video-ati
    glava
    libsForQt5.qt5ct
    #arduino-ide
    kdePackages.filelight
    arandr
    dxvk
    #virt-manager
    #qemu
    dconf
    # inputs.alfis.packages.${pkgs.stdenv.hostPlatform.system}.alfis
    halloy
    v4l-utils
    android-tools
    adb-sync
    pa_applet
    glava
    sops
    age
    qt5.qtgraphicaleffects
 ];
  #programs.adb.enable = true;

  programs = {
    gamemode = {
      enable = true;
      # Разрешить GameMode понижать значение nice (повышать приоритет)
      enableRenice = true; 
      settings = {
        general = {
          # По желанию: на сколько единиц изменять приоритет (чем меньше число, тем выше приоритет, вплоть до -20)
          renice = -10; 
        };
      };
    };
    steam = {
      enable = true;
      remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
      dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
      localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
    };
    obs-studio = {
      enable = true;
      # optional Nvidia hardware acceleration
      package = (
        pkgs.obs-studio.override {
          cudaSupport = true;
        }
      );
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-gstreamer
        obs-vkcapture
        obs-composite-blur
      ];
    };
    zsh = {
      enable = true;
      ohMyZsh = {
        enable = true;
        plugins = [];
        theme = "agnoster";
      };    
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        hidapi
        fuse
        fuse2
        fuse3
        nspr
        libxcomposite
        libxtst
        libxrandr
        libxext
        libx11
        libxfixes
        libGL
        libva
        pipewire
        libxcb
        libxdamage
        libxshmfence
        libxxf86vm
        SDL2
        (pkgs.runCommand "steamrun-lib" {} "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
      ];
    };
  };
  security.polkit.enable = true;
  security.soteria.enable = true;
  security.rtkit.enable = false;

  systemd.services.NetworkManager-wait-online.enable = false;

  systemd.services = {
    # Ускоряем запуск служб
    "getty@tty1".enable = false;
    "autovt@tty1".enable = false;
  };


  services = {
    # logmein-hamachi.enable = true;

    #logind.extraConfig = ''
    #  # hibernate when power button is short-pressed
    #  HandlePowerKey=hibernate
    #'';
    homed.enable = false;
    openssh = {
      enable = true;
      ports = [ 5432 ];
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        X11Forwarding = true;
        AllowUsers = [ "arseniy" ];
      };
    };
    gvfs.enable = true;
    xserver = {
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
          i3status # gives you the default i3 status bar
          i3blocks #if you are planning on using i3blocks over i3status
        ];
      };
    };

    libinput.enable = true;
    libinput.mouse.accelProfile = "adaptive";
    libinput.mouse.accelSpeed = "-0.5";
    libinput.mouse.scrollMethod = "twofinger";

    libinput.touchpad = {
      accelProfile = "adaptive";
      accelSpeed = "-0.5";
      scrollMethod = "twofinger";
      tapping = true;
    };
    
    gnome.gnome-keyring.enable = false;
    flatpak.enable = true;
    fwupd.enable = true;
    power-profiles-daemon.enable = false;

    pipewire = {
      enable = true;
      alsa.enable = true;
      # Disable X11 bell module, which plays a sound on urgency hint
      # (my prompt includes an urgency hint, so I want no sounds).
      extraConfig = {
        pipewire."99-silent-bell.conf" = {
          "context.properties" = {
            "module.x11.bell" = false;
          };
        };
      };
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
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
  };
  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you re
}
