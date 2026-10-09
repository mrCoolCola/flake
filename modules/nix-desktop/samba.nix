{ lib, config, ... }: {
  services.samba-wsdd = {
    enable = true;
    # openFirewall = true;
  };
  services.samba = {
    enable = true;
    # openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "nix-desktop";
        "netbios name" = "nix-desktop";
        "security" = "user";
        "server min protocol" = "NT1";
        "lanman auth" = "yes";
        "ntlm auth" = "yes";
        "hosts allow" = "192.168.0.0/16 192.168.1.0/24 127.0.0.1 192.168.122.0/24 localhost ::1";
        "hosts deny" = "0.0.0.0/0";
        "interfaces" = "lo zt5u447p45 enp0s18f0u2c2 enp1s0f0";
        "bind interfaces only" = "yes";
        "acl allow execute always" = "True";
      };
      "Documents" = {
        "path" = "/home/arseniy/Documents";
        "browseable" = "yes";
        "writeable" = "yes";
        "read only" = "no";
        "create mask" = "0644";
        "directory mask" = "0777";
        "valid users" = "arseniy";
        "force user" = "arseniy";
      };
      "Downloads" = {
        "path" = "/home/arseniy/Downloads";
        "browseable" = "yes";
        "writeable" = "yes";
        "read only" = "no";
        "create mask" = "0644";
        "directory mask" = "0777";
        "valid users" = "arseniy";
        "force user" = "arseniy";
        #"force group" = "groupname";
      };
      "Pictures" = {
        "path" = "/home/arseniy/Pictures";
        "browseable" = "yes";
        "read only" = "no";
        "create mask" = "0644";
        "directory mask" = "0755";
        "valid users" = "arseniy";
        "force user" = "arseniy";
        #"force group" = "groupname";
      };
      "Backups" = {
        "path" = "/data/Backups";
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "no";
        "create mask" = "0644";
        "directory mask" = "0755";
        "valid users" = "arseniy";
        "force user" = "arseniy";
        #"force group" = "groupname";
      };
    };
  };
  # Activation scripts run every time nixos switches build profiles. So if you're
  # pulling the user/samba password from a file then it will be updated during
  # nixos-rebuild. Again, in this example we're using sops-nix with a "samba" entry
  # to avoid cleartext password, but this could be replaced with a static path.
  system.activationScripts = {
    # The "init_smbpasswd" script name is arbitrary, but a useful label for tracking
    # failed scripts in the build output. An absolute path to smbpasswd is necessary
    # as it is not in $PATH in the activation script's environment. The password
    # is repeated twice with newline characters as smbpasswd requires a password
    # confirmation even in non-interactive mode where input is piped in through stdin. 
    print-smbpasswd= {
      text = builtins.trace "setting smbpasswd from nix-sops..." "";
    };
    init_smbpasswd.text = ''
      /run/current-system/sw/bin/printf "$(/run/current-system/sw/bin/cat ${config.sops.secrets.smbpasswd.path})\n$(/run/current-system/sw/bin/cat ${config.sops.secrets.smbpasswd.path})\n" | /run/current-system/sw/bin/smbpasswd -sa arseniy
    '';
  };
}