{ config, pkgs, lib, ... }:{
  services.syncthing = {
    enable = true;
    user = "syncthing";
    dataDir = "/mnt/ext_hdd/syncthing";
    configDir = "/mnt/ext_hdd/syncthing/.config/";
    guiPasswordFile = config.sops.secrets.sync_uipasswd.path;
    key = config.sops.secrets.sync_key.path;
    cert = config.sops.secrets.sync_cert.path;
    settings = {
      devices = {
        "phone" = { id = "56VQBKP-OCK3LFE-MIA2JHG-HBSDK7I-NOF3PGM-2I55MUT-BLR5AR2-NZC7PQ4"; };
        "warcat67" = { id = "SZHPYGT-5POK6GM-ZTQV6MM-4ZZ4YFM-2M2PSLK-XZEV65F-FHAJBS4-7AULYQF"; };
        "serg" = { id = "4F3B5TN-KUYLXCX-MKZGWHO-G2CQ3EU-J2CIZ6A-M4XLWE3-XIVVE2J-GQG2XAG"; };
      };
      # folders = {};
    };
    options.urAccepted = 1;
  };
}