{ lib, pkgs, ... }: let
  webappmodule = import ../common/functions/mkwebapp.nix { inherit pkgs lib; };
  webApps = map webappmodule.mkWebApp [
    { id = "kinopoisk"; name = "КиноПоиск"; url = "https://hd.kinopoisk.ru"; }
    { id = "vkvideo"; name = "ВК Видео"; url = "https://vkvideo.ru"; }
    { id = "rutube"; name = "RuTube"; url = "https://rutube.ru"; }
    {
      id = "twitch";
      name = "Twitch";
      url = "https://www.twitch.tv";
      scale = "1.4"; # at 1.5 it looks ugly af
    }
    {
      id = "youtube";
      name = "YouTube";
      url = "https://www.youtube.com/tv";
      scale = "1.0"; # the TV UI is already sized for a couch
      extraFlags = "--proxy-server='socks5://127.0.0.1:9050' --user-agent='Mozilla/5.0 (SMART-TV; Linux; Tizen 6.0) AppleWebKit/537.36 (KHTML, like Gecko) Version/6.0 TV Safari/537.36'";
    }
  ];
in {
  imports = [
    ../common/networking/tor.nix
    ../common/avahi.nix
    ./hardware.nix
    ./chrome.nix
  ];
  ##########################################################################
  # Boot / firmware
  #
  # You are building this on another machine and moving the disk, so there is
  # no `nixos-generate-config` hardware scan to lean on. Same problem as
  # mkinitcpio's `autodetect`: cast a wide net now, trim it once the board
  # has actually booted and you can run `nixos-generate-config --show-hardware-config`
  # on the real thing.
  ##########################################################################
  ##########################################################################
  # It's a motherboard, not a laptop
  #
  # A bare board often still reports a lid switch (or reports it as *closed*,
  # because the hall sensor / hinge switch isn't there). Left at defaults
  # that means it suspends seconds after boot and you never see a picture.
  ##########################################################################

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchDocked = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandlePowerKey = "suspend";
    IdleAction = "ignore";
  };

  systemd.targets = {
    sleep.enable = false;
    suspend.enable = true;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
  };


  ##########################################################################
  # Plasma Bigscreen
  #
  # There is no `services.desktopManager.plasma6-bigscreen.enable` option, so
  # the session is registered manually via sessionPackages. The session name
  # that lands in /share/wayland-sessions is `plasma-bigscreen-wayland`.
  ##########################################################################

  services.desktopManager.plasma6.enable = true; # required for bigscreen to work
  services.displayManager = {
    sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
    defaultSession = "plasma-bigscreen-wayland";
    autoLogin = {
      enable = true;
      user = "tv";
    };
    sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  xdg.portal = {
    enable = true;
    configPackages = [ pkgs.kdePackages.plasma-bigscreen ];
  };
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # idk why ts sets keymaps for WAYLAND
  services.xserver.xkb = {
    layout = "us,ru";
    options = "grp:alt_shift_toggle";
  };

  programs.kdeconnect.enable = true;
  # Chrome rather than Chromium, deliberately. The streaming services all
  # require Widevine DRM, and google-chrome ships it in the prebuilt binary.
  # `chromium.override { enableWideVine = true; }` also works in principle,
  # but an override means no binary cache hit, and Chromium from source is one
  # of the heaviest builds in nixpkgs — hours on a box like this.
  nixpkgs.config.allowUnfreePredicate =
    pkg: builtins.elem (lib.getName pkg) [ "google-chrome" ];
  environment.systemPackages = with pkgs; [
    kdePackages.plasma-bigscreen
    mpv
    jellyfin-media-player
    firefox
    vim
    git
    vlc
    fastfetch
  ] ++ webApps;

  networking = {
    hostName = "tv";
    networkmanager.enable = true;
    nameservers = [ "9.9.9.9" "1.1.1.1" ];
    # kde connect ports
    firewall = {
      allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
      allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];
    };
  };

  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "ru_RU.UTF-8";

  # users.users.root.initialPassword = "changeme";
  users.users.tv = {
    isNormalUser = true;
    description = "TV";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "i2c" ];
    # Set a password on first boot with `passwd`, or set an initial one here.
    initialPassword = "changeme";
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDCxigwIKLXRppmpxVM3+wOKHZzwyvpZWFspiSEwM7KwvHNcDMDcFi8l00IKrDVSo85QAQIhPKGhaI73tmEhrXuRwzPuptPUBTFUW0IwI/dy5VDx6+iA0c4L2EE8qg0VyCTrO8r80H7jUbDtcWvEF+z5e1NkGpJGVyiBhdSzxZI01oWAVDm28cu2jwNhyuQ+viVER/jLpVqY0bQTGgNbAnJnowBwOfaxilugeMSRgigLKsl6b0G6WuhgIS2UrFhMbpnIRBmY/5W0gA3HY9eOzimPOL1ljMltB0N+GCp4vQ4NYVO8hEKwLPgDjVyKp0r1azD40w10BWl7HEPzqihXRkO6ZQHW9gnooUHwuU89fhyK6SwvWrk3H+Lbp9Tshwddjhjb5nCnri2DCcfdAwhAacFlV+fx+2LNTfxl12FWV7/CV2LsfkLCRj/1QYOWAFU4IuXaXWH/PeeV7p4BJPsHfxt/uz35GbNyfkgG4F57PV1BSeZIx1Fy+CsImfNINhj4Ja+2yB9IpQUs0RIDbFlhf3U2EIJaj2s2VhjlSq+a180tKAEQh8DffzGPAWoHREBzX1Xxwlm13RRTqIzefm2/rEnasydODM7bo2r1AHCf9rwQylGv6vT4BM+CCqkyQz3oDaZBcCe5D6o2AWRqfU4K2KQ3TeUIBn4+j1XAOpaDhkomQ== arseniyshtaub@gmail.com"
    ];
  };

  security.pam.services.sddm.kwallet = {
    package = pkgs.kdePackages.kwallet-pam;
    enable = true;
  };

  # You will not want to walk over to the TV to debug this.
  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
  };

  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
  };

  system.stateVersion = "26.11";
}
