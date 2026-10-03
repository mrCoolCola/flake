{...}:{
  # https://wiki.nixos.org/wiki/Fail2ban
  # https://wiki.nixos.org/wiki/SSH
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "user" ];
      PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
    };
  };
  services.fail2ban.enable = true;
}
