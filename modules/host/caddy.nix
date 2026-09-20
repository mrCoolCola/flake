{config, pkgs, ...}: let 
  mypage = builtins.fetchGit {
    url = "https://github.com/mrCoolCola/http.git";
    ref = "main";
    rev = "d918bab2ebea98e4b90482ceaa5366764470f092";
  };
in {
  services.caddy = {
    enable = false;
    package = pkgs.caddy;
    configFile = pkgs.writeText "Caddyfile" (builtins.readFile ./Caddyfile);
  };
  systemd.tmpfiles.rules = [
    "d /srv 0755 root root -"
  ];
  system.activationScripts.httpRepo = ''
    rm -rf /srv/http
    ln -s ${mypage} /srv/http
  '';
}