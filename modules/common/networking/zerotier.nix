{inputs, lib, config, pkgs, ...}:{
  system.activationScripts = {
    print_zt_identity.text = builtins.trace "installing zt identity from nix-sops..." "";
  };
  services.zerotierone = {
    enable = true;
    joinNetworks = [
      "c7c8172af1d8956c"
    ];
  };
  systemd = {
    services.ztidentity = {
      description = "Identity installer for Zerotier One";
      wantedBy = [ "multi-user.target" "zerotierone.service"];
      before = [ "zerotierone.service" ];
      serviceConfig = {
        ExecStart = let
          script = pkgs.writeScript "install_identity" ''
            #!${pkgs.runtimeShell}
            /run/current-system/sw/bin/cat ${config.sops.secrets.zerotier-public.path} > /var/lib/zerotier-one/identity.public
            /run/current-system/sw/bin/chmod 0644 /var/lib/zerotier-one/identity.public
            /run/current-system/sw/bin/cat ${config.sops.secrets.zerotier-secret.path} > /var/lib/zerotier-one/identity.secret
            /run/current-system/sw/bin/chmod 0600 /var/lib/zerotier-one/identity.secret
          '';
        in "${script}";
      };
    };
    services."zerotierone" = {
      wants = [ "ztidentity.service" ];
      after = [ "ztidentity.service" ];
    };
  };
}
