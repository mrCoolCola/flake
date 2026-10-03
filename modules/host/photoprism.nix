{config, ...}:{
  services.photoprism = {
    enable = true;
    address = "192.168.0.25";
    originalsPath = "/mnt/ext_hdd/photos";
    passwordFile = config.sops.secrets.photoprism_passwd.path;
  };
}