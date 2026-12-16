{...}: {
  sops = {
    defaultSopsFile = ../../.sops.yaml; # Or the correct path to your .sops.yaml
    # Don't mix sshKeyPaths and keyFile
    age.sshKeyPaths = [];
    age.keyFile = "/data/Backups/cola-desk-pq.txt";

    secrets = {
      "password_hash" = {
        sopsFile = ../../secrets/cola-desk/password-hash.yaml; # <-- Points to your password hash file
        owner = "root";
        group = "root";
        mode = "0400";
        neededForUsers = true;
      };
      "zerotier-public" = {
        sopsFile = ../../secrets/cola-desk/zerotier-public.yaml;
        owner = "root";
        group = "root";
        mode = "0644";
        neededForUsers = true;
        restartUnits = [ "ztidentity.service" "zerotierone.service" ];
      };
      "zerotier-secret" = {
        sopsFile = ../../secrets/cola-desk/zerotier-secret.yaml;
        owner = "root";
        group = "root";
        mode = "0600";
        neededForUsers = false;
        restartUnits = [ "ztidentity.service" "zerotierone.service" ];
      };
      "smbpasswd" = {
        sopsFile = ../../secrets/cola-desk/smbpasswd.yaml;
        owner = "root";
        group = "root";
        mode = "0400";
        neededForUsers = false;
      };
      "cache-priv-key" = {
        sopsFile = ../../secrets/cola-desk/cache-priv-key.enc;
        format = "binary";
        owner = "root";
        group = "root";
        mode = "0444";
      };
    };
  };
}
