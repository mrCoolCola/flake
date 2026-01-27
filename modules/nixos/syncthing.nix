{ config, pkgs, ... }:

{
  services.syncthing = {
    enable = true;
    user = "mrcoolcola";
    dataDir = "/home/mrcoolcola";  # default location for new folders
    configDir = "/home/mrcoolcola/.config/syncthing";
    settings = {
      devices = {
        "phone" = { id = "QPD4RQZ-QJWYI6O-P2HH3EH-SDVULAA-7CAAHVU-WZ5HPCP-QY2LTFA-4Q6MNQW"; };
      };
      folders = {
        obsidian = {
          id = "tg2r8-nn5ct";
          path = "~/Documents/obsidian";
          devices = [ "phone" ];
          ignorePerms = true;
        };
        bardak = {
          id = "pdo4u-8dorn";
          path = "~/Documents/misc";
          devices = [ "phone" ];
          ingorePerms = true;
        };
      };
    };
  };
}
