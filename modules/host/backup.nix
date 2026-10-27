{...}:{
  programs.rclone = {
    enable = true;
    remotes.gdrive = {
      config = {
        type = "drive";
        scope = "drive";
        # Вставьте сюда ваш Client ID из Google Cloud Console
        client_id = "105277163287930693253.apps.googleusercontent.com";
        # Опционально: можно также указать client_secret
        # client_secret = "ВАШ_CLIENT_SECRET";
      };
      # Укажите путь к файлу с JSON-токеном, полученным на шаге 2
      secrets.token = "/root/rclone-gdrive-token";
    };
  };

  services.borgbackup = {
    repos.test ={
      path = "/mnt/ext_hdd/repo";
      authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFQT73WSTXfoRPYRbgWCpLgSFKfa3C/ktWHGsCW3RnPD Borg Backup"
      ];
    };
    jobs."media" = {
      paths = [
        "/mnt/ext_hdd/photos"
        "/mnt/ext_hdd/music"
      ];
      repo = "/mnt/ext_hdd/repo";
      encryption = {
        mode = "repokey-blake2";
        passCommand = "cat /root/borgbackup/passphrase";
      };
      environment.BORG_RSH = "ssh -i /root/borgbackup/ssh_key";
      compression = "auto,lzma";
      startAt = "weekly";
    };
  };
}