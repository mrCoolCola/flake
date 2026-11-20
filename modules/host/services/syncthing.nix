{ config, pkgs, lib, ... }:{
  services.syncthing = {
    enable = true;
    user = "syncthing";
    dataDir = "/mnt/ext_hdd/syncthing";
    configDir = "/mnt/ext_hdd/syncthing/.config/";
    guiPasswordFile = "${config.sops.secrets.sync_uipasswd.path}";
    key = "${config.sops.secrets.sync_key.path}";
    cert = "${config.sops.secrets.sync_cert.path}";
    settings = {
      devices = {
        "phone" = { id = "56VQBKP-OCK3LFE-MIA2JHG-HBSDK7I-NOF3PGM-2I55MUT-BLR5AR2-NZC7PQ4"; };
        "warcat67" = { id = "SZHPYGT-5POK6GM-ZTQV6MM-4ZZ4YFM-2M2PSLK-XZEV65F-FHAJBS4-7AULYQF"; };
        "serg" = { id = "4F3B5TN-KUYLXCX-MKZGWHO-G2CQ3EU-J2CIZ6A-M4XLWE3-XIVVE2J-GQG2XAG"; };
        "desktop" = { id = "4XQFKDH-UUUOAEM-RCKNXAB-YPB6S4O-2VZP333-D26OBKA-7JY46WC-56X3AQ6"; };
        "laptop" = { id = "QPS7HLI-OPDJL4Q-47SELGL-V2VVAYM-GSHMS6Q-7CGDNR4-ZO4NULI-SHFJYAT"; };
        "rigmik" = { id = "COGFDPK-HUGM244-XAU6Q6V-PDLIN3C-74CG26K-7PMOWYA-W6IDOBR-4NBL2AW"; };
      };
      folders = {
        obsidian = {
          id = "tg2r8-nn5ct";
          path = "/mnt/ext_hdd/syncthing/obsidian";
          devices = [ "phone" "laptop" "desktop" "rigmik"];
        };
        bardak = {
          id = "pdo4u-8dorn";
          path = "/mnt/ext_hdd/syncthing/bardak";
          devices = [ "phone" "laptop" "desktop" "rigmik" ];
        };
        obshak = {
          id = "9zvri-migs6";
          path = "/mnt/ext_hdd/syncthing/obshak";
          devices = [ "phone" "warcat67" "laptop" "desktop" ];
        };
        tox = {
          id = "pznsx-quuve";
          path = "/mnt/ext_hdd/syncthing/tox";
          devices = [ "desktop" "laptop" ];
        };
        rassledovanie = {
          id = "nh3ej-6bjdz";
          path = "/mnt/ext_hdd/syncthing/rassledovanie";
          devices = [ "serg" "desktop" ];
        };
        music = {
          id = "nwc7o-vwhkw";
          path = "/mnt/ext_hdd/music";
          devices = [ "desktop" ];
          copyOwnershipFromParent = true;
        };
      };
      gui = {
        user = "syncthing";
      };
      options.urAccepted = 1;
    };
  };
  users.users.${config.services.syncthing.user}.extraGroups = [ "jellyfin" ];
}