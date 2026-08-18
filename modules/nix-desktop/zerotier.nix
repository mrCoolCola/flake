{lib, config, ...}:{
  system.activationScripts = {
    print_zt_identity.text = builtins.trace "installing zt identity from nix-sops..." "";
    zerotier_identity.text = ''
      # Write decrypted keys to files
      /run/current-system/sw/bin/cat ${config.sops.secrets.zerotier-public.path} > /var/lib/zerotier-one/identity.public
      /run/current-system/sw/bin/chmod 0644 /var/lib/zerotier-one/identity.public
      /run/current-system/sw/bin/cat ${config.sops.secrets.zerotier-secret.path} > /var/lib/zerotier-one/identity.secret
      /run/current-system/sw/bin/chmod 0600 /var/lib/zerotier-one/identity.secret
      /run/current-system/sw/bin/cat ${config.sops.secrets.zt_authtoken.path} > /var/lib/zerotier-one/authtoken.secret
      /run/current-system/sw/bin/chmod 0600 /var/lib/zerotier-one/authtoken.secret
    '';
  };
}