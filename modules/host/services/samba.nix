{ config, ... }:
let 
  smb_username = "hostsmb";
in {
  # 1. Declare the underlying Linux user
  users.users.${smb_username} = {
    isSystemUser = true;
    group = "users";
    shell = "/run/current-system/sw/bin/nologin"; 
  };
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "Шары на хосте";
        "netbios name" = "smb-host";
        "security" = "user";
        "map to guest" = "Bad User";
        # aaall shit to login from winxp and others
        "server min protocol" = "NT1";
        "lanman auth" = "yes";
        "ntlm auth" = "yes";
        "client min protocol" = "NT1";
        "client lanman auth" = "yes";
        "client ntlmv2 auth" = "yes";
        "server signing" = "auto";
        # /16 includes 1.0/24 and 0.0/24
        "hosts allow" = "192.168.0.0/16 localhost";
        "hosts deny" = "0.0.0.0/0";
        "acl allow execute always" = "True";
        # encodings for idk
        "unix charset" = "UTF-8";
        "display charset" = "UTF-8";
        "dos charset" = "CP866";
      };
      "Syncthing" = {
        "path" = "/mnt/ext_hdd/syncthing";
        "comment" = "Папки из Syncthing";
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "no";
        "create mask" = "0644";
        "directory mask" = "0755";
        "valid users" = smb_username;
        "force user" = "root";
        "force group" = "root";
      };
      "Movies" = {
        "path" = "/mnt/ext_hdd/movies";
        "comment" = "Фильмы";
        "browseable" = "yes";
        "read only" = "yes";
        "guest ok" = "yes";
      };
      "Shows" = {
        "path" = "/mnt/ext_hdd/series";
        "comment" = "Сериалы";
        "browseable" = "yes";
        "read only" = "yes";
        "guest ok" = "yes";
      };
      "Music" = {
        "path" = "/mnt/ext_hdd/music";
        "comment" = "Куча музыки";
        "browseable" = "yes";
        "read only" = "yes";
        "guest ok" = "yes";
      };
      "MeTube" = {
        "path" = "/mnt/ext_hdd/metube";
        "comment" = "Скачанные yt-dlp видики";
        "browseable" = "yes";
        "read only" = "yes";
        "guest ok" = "yes";
      };
      "Software" = {
        "path" = "/srv/files/software";
        "comment" = "Репозиторий пиратского софта";
        "browseable" = "yes";
        "read only" = "yes";
        "guest ok" = "yes";
      };
    };
  };

  services.samba-wsdd = {
    enable = true;
    openFirewall = true;
  };

  services.avahi = {
    publish.enable = true;
    publish.userServices = true;
    nssmdns4 = true;
    enable = true;
    openFirewall = true;
  };
  system.activationScripts = {
    print-smbpasswd= {
      text = builtins.trace "setting smbpasswd from nix-sops..." "";
    };
    init_smbpasswd.text = ''
      /run/current-system/sw/bin/printf "$(/run/current-system/sw/bin/cat ${config.sops.secrets.smbpasswd.path})\n$(/run/current-system/sw/bin/cat ${config.sops.secrets.smbpasswd.path})\n" | /run/current-system/sw/bin/smbpasswd -sa ${smb_username}
    '';
  };
}