{inputs, pkgs, config, ...}:let 
  mega_pwd.path = config.sops.secrets.mega_pwd.path;
in{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  users.users.backup = {
    isNormalUser = true;
    # autostart systemd user units on system boot
    linger = true;
    # for read rights on photos and music
    extraGroups = [ "photoprism" "jellyfin" ];
  };
  programs.fuse = {
    enable = true;
    userAllowOther = true; # allows users to mount
  };
  home-manager = {
    backupFileExtension = "back";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.backup = { config, pkgs, ... }: {
      programs.rclone = {
        enable = true;
        remotes.mega = {
          config.type = "mega";
          config.user = "arseniyshtaub@gmail.com";
          secrets.pass = mega_pwd.path;
          mounts."/" = { # name is the path in the remote
            enable = true;
            autoMount = true;
            mountPoint = "/home/backup/mega";
            options = {
              # it times out before it can cache it
              vfs-cache-mode = "off";
            };
          };
        };
      };
      home.sessionVariables = {
        XDG_RUNTIME_DIR = "/run/user/$(id -u)";
        DBUS_SESSION_BUS_ADDRESS = "unix:path=$XDG_RUNTIME_DIR/bus";
      };
      home.stateVersion = "26.11"; # do not touch
    };
  };
  systemd.services."backup" = {
    description = "Custom script for backing up photos and music";
    script = ''
      set -euo pipefail
      ${pkgs.p7zip}/bin/7z -bsp1 -mhe=on -p"$(cat ${config.sops.secrets."7z_pwd".path})" a /home/backup/mega/backup.7z ${config.services.photoprism.originalsPath} /mnt/ext_hdd/music
    '';
    serviceConfig = {
      Type = "oneshot";
      User = "backup";
      # Prevents the service from automatically starting on rebuild. See https://discourse.nixos.org/t/how-to-prevent-custom-systemd-service-from-restarting-on-nixos-rebuild-switch/43431
      RemainAfterExit = true; 
    };
  };
  systemd.timers.backup = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      Unit       = "backup.service";
      OnCalendar = "Mon *-*-* 04:00:00";
      Persistent = true; 
    };
  };
}