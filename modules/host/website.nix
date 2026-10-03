{pkgs, config, ...}: let 
  mypage = builtins.fetchGit {
    url = "https://github.com/mrCoolCola/http.git";
    ref = "main";
    rev = "4213623aee20741931aa138565502b8c9f34d15a";
  };
in {
  # https://wiki.nixos.org/wiki/Caddy
  services.caddy = {
    enable = true;
    package = pkgs.caddy;
    configFile = pkgs.writeText "Caddyfile" (builtins.readFile ./Caddyfile);
  };
  systemd.tmpfiles.rules = [
    "d /srv 0755 root -"
  ];
  system.activationScripts = {
    httpRepo = ''
      rm -rf /srv/http
      ln -s ${mypage} /srv/http
      chown caddy:caddy /srv/http -R
    '';
    eepsite_key = ''
      /run/current-system/sw/bin/cp ${config.sops.secrets.eepsite.path} /var/lib/i2pd/mrcoolcola.dat
    '';
  };
  # ../common/networking/i2pd.nix
  services.i2pd.serverTunnels.mrcoolcola = {
    enable = true;
    keys = "mrcoolcola.dat";
    host = "127.0.0.1";
    port = 80;
  };
}