{...}:{
  # https://wiki.nixos.org/wiki/Fail2ban
  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
    settings.KbdInteractiveAuthentication = false;
  };
  services.fail2ban.enable = true;
}