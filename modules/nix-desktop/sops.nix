{...}: {
  sops = {
    defaultSopsFile = ../../.sops.yaml; # Or the correct path to your .sops.yaml
    # Don't mix sshKeyPaths and keyFile
    age.sshKeyPaths = [];
    age.keyFile = "/data/Backups/keys.txt";

    secrets = {
      "password_hash" = {
        sopsFile = ../../secrets/password-hash.yaml; # <-- Points to your password hash file
        owner = "root";
        group = "root";
        mode = "0400";
        neededForUsers = true;
      };
      "zerotier-public" = {
        sopsFile = ../../secrets/nix-desktop/zerotier-public.yaml;
        owner = "root";
        group = "root";
        mode = "0644";
        neededForUsers = true;
      };
      "zerotier-secret" = {
        sopsFile = ../../secrets/nix-desktop/zerotier-secret.yaml;
        owner = "root";
        group = "root";
        mode = "0600";
        neededForUsers = true;
      };
      "zt_authtoken" = {
        sopsFile = ../../secrets/nix-desktop/zt_authtoken.yaml;
        owner = "root";
        group = "root";
        mode = "0600";
        neededForUsers = true;    
      };
      "yadisk-passwd" = {
        sopsFile = ../../secrets/yadisk-passwd.yaml;
        owner = "root";
        group = "root";
        mode = "0400";
        neededForUsers = true;
      };
    };
  };
}
