{pkgs, ...}:{
  # MySQL
  services.mysql = {
    enable = true;
    # dataDir = "/mnt/ext_hdd/mysql";
    package = pkgs.mariadb;
    ensureDatabases = [ "photoprism" ];
    ensureUsers = [{
      name = "photoprism";
      ensurePermissions = {
        "photoprism.*" = "ALL PRIVILEGES";
      };
    }];
    settings.mysqld.bind-address = "127.0.0.1";
  };
}