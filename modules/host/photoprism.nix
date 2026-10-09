{config, pkgs, ...}:{
  services.photoprism = {
    enable = true;
    address = "127.0.0.1";
    originalsPath = "/mnt/ext_hdd/photos";
    # passwordFile = config.sops.secrets.photoprism_passwd.path;
    settings = {
      # PHOTOPRISM_ADMIN_PASSWORD_FILE = "${config.sops.secrets.photoprism_passwd.path}";
      # PHOTOPRISM_ADMIN_PASSWORD = "${builtins.readFile config.sops.secrets.photoprism_passwd.path}";
      PHOTOPRISM_ADMIN_USER = "admin";
      PHOTOPRISM_DEFAULT_LOCALE = "ru";
      PHOTOPRISM_DATABASE_DRIVER = "mysql";
      PHOTOPRISM_DATABASE_NAME = "photoprism";
      PHOTOPRISM_DATABASE_SERVER = "/run/mysqld/mysqld.sock";
      PHOTOPRISM_DATABASE_USER = "photoprism";
      PHOTOPRISM_SITE_TITLE = "фоточке";
      PHOTOPRISM_DEFAULT_THEME = "Vanta";
      PHOTOPRISM_TRUSTED_PROXY = "127.0.0.1";
      PHOTOPRISM_SITE_URL = "http://127.0.0.1:2342/photoprism/";
    };
  };
  # MySQL
  services.mysql = {
    enable = true;
    dataDir = "/mnt/ext_hdd/mysql";
    package = pkgs.mariadb;
    ensureDatabases = [ "photoprism" ];
    ensureUsers = [ {
      name = "photoprism";
      ensurePermissions = {
        "photoprism.*" = "ALL PRIVILEGES";
      };
    } ];
    settings.mysqld.bind-address = "127.0.0.1";
  };
}