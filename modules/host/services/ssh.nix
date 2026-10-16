{...}:{
  # https://wiki.nixos.org/wiki/Fail2ban
  # https://wiki.nixos.org/wiki/SSH
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password";
      AllowAgentForwarding = true;
      AllowUsers = [ "user" "root" ];
      PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
    };
  };
  programs.ssh.startAgent = true; # for git
  services.fail2ban.enable = true;
}
