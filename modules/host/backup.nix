{inputs, pkgs, config, ...}:let 
  backup_script = pkgs.writeShellScriptBin "backup_script" ''
    7z -mhe=on -p'${builtins.readFile config.sops.secrets.backup_pwd.path}' a backup.7z ${config.services.photoprism.originalsPath} /mnt/ext_hdd/music
  '';
in{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  users.users.backup = {
    isNormalUser = true;
    # for read rights on photos and music
    extraGroups = [ "photoprism" "jellyfin" ];
  };
  home-manager.users.backup = { pkgs, ... }: {
    home.packages = with pkgs; [ p7zip rclone ];
    programs.rclone = {
      enable = true;
      remotes.mega = {
        config.type = "mega";
        config.user = "arseniyshtaub@gmail.com";
        secrets.pass = config.sops.secrets."backup/mega_pwd".path;
        mounts.mega = {
          enable = true;
          autoMount = true;
          mountPoint = "/home/backup/mega";
        };
      };
    };
    home.stateVersion = "26.11"; # do not touch
  };
}