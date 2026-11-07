{pkgs, config, ...}: let 
  mypage = builtins.fetchGit {
    url = "https://github.com/mrCoolCola/http.git";
    ref = "main";
  };
  pac = builtins.fetchGit {
    url = "https://github.com/mrCoolCola/PAC.git";
    ref = "main";
  };
in {
  # https://wiki.nixos.org/wiki/Caddy
  services.caddy = {
    enable = true;
    package = pkgs.caddy;
      environmentFile = config.sops.templates."caddy.env".path; # чтоб metube_hash был в окружении
    configFile = pkgs.writeText "Caddyfile" (builtins.readFile ./Caddyfile);
  };
  systemd.tmpfiles.rules = [
    "d /srv 0755 root -"
    "d /srv/files 0755 root -"
  ];
  system.activationScripts = {
    httpRepo = ''
      rm -rf /srv/http /srv/files/PAC
      ln -s ${mypage} /srv/http
      ln -s ${pac} /srv/files/PAC
      chown caddy:caddy /srv/http -R
      chown caddy:caddy /srv/files/PAC -R
    '';
    keys_install = ''
      /run/current-system/sw/bin/cp ${config.sops.secrets.eepsite.path} /var/lib/i2pd/mrcoolcola.dat
      /run/current-system/sw/bin/cp ${config.sops.secrets.onion-key.path} ${config.services.tor.relay.onionServices."website".path}/hs_ed25519_secret_key
      /run/current-system/sw/bin/rm -rf ${config.services.tor.relay.onionServices."website".path}/hs_ed25519_public_key
      /run/current-system/sw/bin/rm -rf ${config.services.tor.relay.onionServices."website".path}/hostname
    '';
  };
  # ../common/networking/i2pd.nix
  services.i2pd.serverTunnels.mrcoolcola = {
    enable = true;
    keys = "mrcoolcola.dat";
    host = "127.0.0.1";
    port = 80;
  };
  # ../common/networking/tor.nix
  services.tor.relay.onionServices."website" = {
    map = [{ port = 80; target = { addr = "127.0.0.1"; port = 80; };}];
    path = "/var/lib/tor/website/";
  };
  # ../common/networking/yggdrasil.nix
  services.yggdrasil.settings.PrivateKeyPath = config.sops.secrets.ygg-key.path;
}