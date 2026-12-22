{ config, pkgs, ... }:

{
  services.syncthing = {
    enable = true;
    user = "mrcoolcola";
    dataDir = "/home/mrcoolcola";  # default location for new folders
    configDir = "/home/mrcoolcola/.config/syncthing";
    settings = {
      devices = {
        "phone" = { id = "56VQBKP-OCK3LFE-MIA2JHG-HBSDK7I-NOF3PGM-2I55MUT-BLR5AR2-NZC7PQ4"; };
        "komp" = { id = "5QEDGCM-EG3BVT6-F32PXEA-IPGJG5Q-XH2HPQX-QAHJ4MP-RWQNXYZ-5ZWFLA3"; };
        "host" = { id = "UXF2QEU-OQP2MGV-IWQUIK5-7SG2QC7-KZW4IBW-7NS44KE-CBM4LRE-CHIY4AZ"; };
        "warcat67" = { id = "SZHPYGT-5POK6GM-ZTQV6MM-4ZZ4YFM-2M2PSLK-XZEV65F-FHAJBS4-7AULYQF"; };
        "dark" = { id = "AD4N6VQ-ZKZX5O3-TRQQP5U-NN6QCDA-QKQUBQO-JXWJZVM-LL6TNXX-JP2DVQT"; };
      };
      folders = {
        obsidian = {
          id = "tg2r8-nn5ct";
          path = "~/Documents/obsidian";
          devices = [ "phone" "host"];
          ignorePerms = true;
          versioning = {
            type = "simple";
            params.keep = "3";
            params.cleanoutDays = "1000";
          };
        };
        bardak = {
          id = "pdo4u-8dorn";
          path = "~/Documents/misc";
          devices = [ "phone" "host" ];
          ingorePerms = true;
          versioning = {
            type = "simple";
            params.keep = "3";
            params.cleanoutDays = "1000";
          };
        };
        obshak = {
          id = "9zvri-migs6";
          path = "~/Documents/obshak";
          devices = [ "phone" "host" "warcat67" "dark"];
          ignorePerms = true;
          versioning = {
            type = "simple";
            params.keep = "3";
            params.cleanoutDays = "1000";
          };
        };
      };
    };
  };
}
