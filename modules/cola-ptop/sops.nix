{...}: {
  sops = {
    defaultSopsFile = ../../.sops.yaml; # Or the correct path to your .sops.yaml
    # Don't mix sshKeyPaths and keyFile
    age.sshKeyPaths = [];
    age.keyFile = "/media/pomoika/keys.txt";

    secrets = {
      "password_hash" = {
        sopsFile = ../../secrets/cola-ptop/password-hash.yaml; # <-- Points to your password hash file
        owner = "root";
        group = "root";
        mode = "0400";
        neededForUsers = true;
      };
      "zerotier-public" = {
        sopsFile = ../../secrets/cola-ptop/zerotier-public.yaml;
        owner = "root";
        group = "root";
        mode = "0644";
        neededForUsers = false;
        restartUnits = [ "ztidentity.service" "zerotierone.service" ];
      };
      "zerotier-secret" = {
        sopsFile = ../../secrets/cola-ptop/zerotier-secret.yaml;
        owner = "root";
        group = "root";
        mode = "0600";
        neededForUsers = false;
        restartUnits = [ "ztidentity.service" "zerotierone.service" ];
      };
    };
  };
}
