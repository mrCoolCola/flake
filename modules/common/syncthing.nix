{ config, pkgs, lib, ... }: let
  commonFolderConfig = {
    ignorePerms = true;
    versioning = {
      type = "simple";
      params.keep = "3";
      params.cleanoutDays = "100";
    };
  };
  baseFolders = {
    obsidian = {
      id = "tg2r8-nn5ct";
    } // commonFolderConfig; # that imports afaik
    bardak = {
      id = "pdo4u-8dorn";
    } // commonFolderConfig;
    obshak = {
      id = "9zvri-migs6";
    } // commonFolderConfig;
    tox = {
      id = "pznsx-quuve";
    } // commonFolderConfig;
    rassledovanie = {
      id = "nh3ej-6bjdz";
    } // commonFolderConfig;
    music = {
      id = "nwc7o-vwhkw";
    } // commonFolderConfig;
  };
in {
  services.syncthing = rec {
    enable = true;
    user = if config.networking.hostName == "nixos" then "mrcoolcola" else "arseniy";
    dataDir = "/home/${user}";
    configDir = "/home/${user}/.config/syncthing";
    settings = lib.mkMerge [
      {
        devices = {
          "phone" = { id = "56VQBKP-OCK3LFE-MIA2JHG-HBSDK7I-NOF3PGM-2I55MUT-BLR5AR2-NZC7PQ4"; };
          "host" = { id = "VA54JJL-S3XPAPC-RLS3T2K-LWGQQOH-LHYKKHY-KR2YJXQ-3644KS7-2NKO5AG"; };
          "warcat67" = { id = "SZHPYGT-5POK6GM-ZTQV6MM-4ZZ4YFM-2M2PSLK-XZEV65F-FHAJBS4-7AULYQF"; };
          "serg" = { id = "4F3B5TN-KUYLXCX-MKZGWHO-G2CQ3EU-J2CIZ6A-M4XLWE3-XIVVE2J-GQG2XAG"; };
          "rigmik" = { id = "COGFDPK-HUGM244-XAU6Q6V-PDLIN3C-74CG26K-7PMOWYA-W6IDOBR-4NBL2AW"; };
        };
        folders = baseFolders;
      }
      (lib.optionalAttrs (config.networking.hostName == "nix-desktop") {
        devices."laptop" = { id = "QPS7HLI-OPDJL4Q-47SELGL-V2VVAYM-GSHMS6Q-7CGDNR4-ZO4NULI-SHFJYAT"; };
        folders = {
          obsidian = {
            path = "/data/Obsidian";
            devices = [ "phone" "host" "laptop" "rigmik" ];
          };
          bardak = {
            path = "~/Documents/misc";
            devices = [ "phone" "host" "laptop" "rigmik" ];
          };
          obshak = {
            path = "~/Documents/obshak";
            devices = [ "phone" "host" "warcat67" "laptop" ];
          };
          tox = {
            path = "~/.config/tox";
            devices = [ "host" "laptop" ];
          };
          rassledovanie = {
            path = "~/Documents/Rassledovanie";
            devices = [ "serg" "host" ];
          };
          music = {
            path = "~/Music";
            devices = [ "host" ];
          };
        };
      })
      (lib.optionalAttrs (config.networking.hostName == "nixos") {
        devices."komput" = { id = "5QEDGCM-EG3BVT6-F32PXEA-IPGJG5Q-XH2HPQX-QAHJ4MP-RWQNXYZ-5ZWFLA3"; };
        folders = {
          obsidian = {
            path = "~/Documents/obsidian";
            devices = [ "phone" "host" "komput" ];
          };
          bardak = {
            path = "~/Documents/misc";
            devices = [ "phone" "host" "komput" ];
          };
          obshak = {
            path = "~/Documents/obshak";
            devices = [ "phone" "host" "warcat67" "komput" ];
          };
          tox = {
            path = "~/.config/tox";
            devices = [ "host" "komput" ];
          };
          rassledovanie = {
            path = "~/Documents/Rassledovanie";
            devices = [ "serg" "host" ];
          };
        };
      })
    ];
  };
}
