{config, ...}: {
  sops = {
    useSystemdActivation = true;
    defaultSopsFile = ../../.sops.yaml; # Or the correct path to your .sops.yaml
    # Don't mix sshKeyPaths and keyFile
    age.sshKeyPaths = [];
    age.keyFile = "/mnt/ext_hdd/keys.txt";

    secrets = {
      "zerotier-public" = {
        sopsFile = ../../secrets/host/zerotier/public.yaml;
        owner = "root";
        group = "root";
        mode = "0644";
        neededForUsers = true;
        restartUnits = [ "ztidentity.service" "zerotierone.service" ];
      };
      "zerotier-secret" = {
        sopsFile = ../../secrets/host/zerotier/secret.yaml;
        owner = "root";
        group = "root";
        mode = "0600";
        neededForUsers = false;
        restartUnits = [ "ztidentity.service" "zerotierone.service" ];
      };
      "onion-key" = {
        sopsFile = ../../secrets/host/website/onion.enc;
        format = "binary";
        owner = "tor";
        group = "tor";
        mode = "600";
      };
      "eepsite" = {
        sopsFile = ../../secrets/host/website/eepsite.enc;
        format = "binary";
        owner = "root";
        group = "root";
        mode = "0644";
      };
      "metube_hash" ={
        sopsFile = ../../secrets/host/website/metube_hash.yaml;
        owner = config.services.caddy.user;
      };
      "smbpasswd" = {
        sopsFile = ../../secrets/host/smbpasswd.yaml;
        owner = "root";
        group = "root";
        mode = "0600";
      };
      "photoprism_passwd" = {
        sopsFile = ../../secrets/host/photoprism_passwd.yaml;
        owner = "photoprism";
        group = "photoprism";
        mode = "0644";
      };
      "sync_uipasswd" = {
        sopsFile = ../../secrets/host/syncthing/uipasswd.yaml;
        owner = "syncthing";
        group = "syncthing";
        mode = "0600";
      };
      "sync_cert" = {
        sopsFile = ../../secrets/host/syncthing/cert.enc;
        format = "binary";
        owner = "syncthing";
        group = "syncthing";
        mode = "0600";
      };
      "sync_key" = {
        sopsFile = ../../secrets/host/syncthing/key.enc;
        format = "binary";
        owner = "syncthing";
        group = "syncthing";
        mode = "0600";
      };
      "bobert_token" = {
        sopsFile = ../../secrets/host/bobert_token.yaml;
        owner = "nobody";
        group = "nogroup";
        mode = "444";
      };
      "ygg-key" = {
        sopsFile = ../../secrets/host/yggdrasil_key.enc;
        format = "binary";
        # yggdrasil systemd unit has DynamicUser
        owner = "root";
        group = "nogroup";
        mode = "0400";
      };
      "radicale_htpasswd" = {
        sopsFile = ../../secrets/host/radicale_htpasswd.enc;
        format = "binary";
        owner = "radicale";
        group = "radicale";
        mode = "0444";
      };
      "isonet" = {
        sopsFile = ../../secrets/host/isonet.yaml;
        owner = "root";
        group = "nogroup";
        mode = "0400";
      };
      "7z_pwd" = {
        sopsFile = ../../secrets/host/backup/7z_pwd.yaml;
        owner = "backup";
        group = "nogroup";
        mode = "0400";
      };
      "mega_pwd" = {
        sopsFile = ../../secrets/host/backup/mega_pwd.yaml;
        owner = "backup";
        group = "nogroup";
        mode = "0400";
      };
    };
    # костыль, чтоб caddy мог взять hash 
    templates."caddy.env".content = ''
      METUBE_HASH=${builtins.readFile config.sops.secrets.metube_hash.path}
    '';
  };
}
