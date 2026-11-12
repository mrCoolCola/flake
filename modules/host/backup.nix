{inputs, pkgs, config, ...}:let 
  backup_script = pkgs.writeShellScriptBin "backup_script" ''
    7z -mhe=on -p'${builtins.readFile config.sops.secrets."7z_pwd".path}' a backup.7z ${config.services.photoprism.originalsPath} /mnt/ext_hdd/music
  '';
  mega_pwd.path = config.sops.secrets.mega_pwd.path;
in{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  users.users.backup = {
    isNormalUser = true;
    # start dbus session on boot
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
      home.packages = with pkgs; [ p7zip rclone ];
      programs.rclone = {
        enable = true;
        remotes.mega = {
          config.type = "mega";
          config.user = "arseniyshtaub@gmail.com";
          secrets.pass = mega_pwd.path;
          mounts.mega = {
            enable = true;
            autoMount = true;
            mountPoint = "/home/backup/mega";
          };
        };
      };
      home.stateVersion = "26.11"; # do not touch
    };
  };
}